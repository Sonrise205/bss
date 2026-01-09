local v0 = {};
local l_C_0 = script:WaitForChild("C");
local l_Size_0 = l_C_0.Size;
l_C_0.Size = Vector3.new(0, 0, 0, 0);
local v3 = l_Size_0 * Vector3.new(1.5, 1.5, 1.5, 0);
l_C_0.Anchored = true;
local l_Sparkles_0 = l_C_0:WaitForChild("Sparkles");
l_Sparkles_0.Parent = nil;
local _ = game.Workspace:WaitForChild("TreasureCollectibles");
local l_Folder_0 = Instance.new("Folder");
l_Folder_0.Name = "Collectibles";
l_Folder_0.Parent = game.Workspace.Camera;
l_Folder_0 = game.Workspace.Collectibles;
local l_Sound_0 = Instance.new("Sound");
l_Sound_0.Volume = 0.25;
l_Sound_0.SoundId = "rbxassetid://500472891";
local v8 = false;
if workspace.ServerType == "Release" then
    v8 = require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame;
end;
local l_TweenService_0 = game:GetService("TweenService");
local _ = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local v11 = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
local _ = {
    Rotation = Vector3.new(0, 360, 0, 0)
};
local v13 = TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local v14 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local _ = function(_) --[[ Line: 66 ]] --[[ Name: tweenSpawn ]]

end;
local v17 = TweenInfo.new(0.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local v18 = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false);
local v19 = CFrame.fromEulerAnglesXYZ(0, 0, 1.5707963267948966);
local _ = CFrame.fromEulerAnglesXYZ(3.141592653589793, 0, 0);
local _ = function(v21) --[[ Line: 80 ]] --[[ Name: tweenCollect ]]
    -- upvalues: v19 (copy), l_Size_0 (copy), l_TweenService_0 (copy), v17 (copy), v18 (copy)
    local l_Body_0 = v21.Body;
    for _, v24 in ipairs(v21.Tweens) do
        v24:Cancel();
    end;
    l_Body_0.Transparency = 0;
    local v25 = {
        CFrame = (l_Body_0.CFrame + Vector3.new(0, 3.5, 0, 0)) * v19, 
        Size = l_Size_0 * Vector3.new(1.5, 1.5, 1.5, 0)
    };
    local v26 = l_TweenService_0:Create(l_Body_0, v17, v25);
    local v27 = l_TweenService_0:Create(l_Body_0, v18, {
        Transparency = 1, 
        Size = Vector3.new(0, 0, 0, 0)
    });
    v26.Completed:connect(function() --[[ Line: 106 ]]
        -- upvalues: v27 (copy), l_Body_0 (copy)
        v27:Play();
        v27.Completed:connect(function() --[[ Line: 109 ]]
            -- upvalues: l_Body_0 (ref)
            l_Body_0:Destroy();
        end);
    end);
    v26:Play();
end;
local v29 = {};
v0.Spawn = function(v30) --[[ Line: 125 ]] --[[ Name: Spawn ]]
    -- upvalues: l_C_0 (copy), l_Sparkles_0 (copy), l_Folder_0 (ref), v11 (copy), l_TweenService_0 (copy), v14 (copy), v13 (copy), l_Size_0 (copy), l_Sound_0 (copy), v29 (ref)
    local v31 = l_C_0:Clone();
    v31.Anchored = true;
    v31.Color = v30.Color;
    v31.FrontDecal.Texture = v30.Icon;
    v31.BackDecal.Texture = v30.Icon;
    v31.CFrame = CFrame.new(v30.Pos);
    if v30.Glow then
        v31.Material = Enum.Material.Neon;
    end;
    if v30.Sparkles then
        l_Sparkles_0:Clone().Parent = v31;
    end;
    if v30.IconColor then
        v31.FrontDecal.Color3 = v30.IconColor;
        v31.BackDecal.Color3 = v30.IconColor;
    end;
    if v30.Rainbow then
        require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(v31);
    end;
    v31.Parent = l_Folder_0;
    local v32 = {};
    local v33 = {
        CFrame = v31.CFrame * v11
    };
    local v34 = l_TweenService_0:Create(v31, v14, v33);
    v34:Play();
    v32[1] = v34;
    local v35 = l_TweenService_0:Create(v31, v13, {
        Size = l_Size_0
    });
    v35:Play();
    v32[2] = v35;
    if not v30.SilentSpawn then
        local v36 = l_Sound_0:Clone();
        v36.Parent = v31;
        v36:Play();
    end;
    local v37 = {
        Body = v31, 
        Dur = v30.Dur, 
        SpawnTime = v30.SpawnTime, 
        Tweens = v32
    };
    if v30.Transparent then
        v31.Transparency = 1;
        v37.Transparent = true;
    end;
    if v30.TreasureID then
        local v38 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local l_Treasures_0 = v38.Treasures;
        if not l_Treasures_0 then
            l_Treasures_0 = {};
            v38.Treasures = l_Treasures_0;
        end;
        local l_TreasureID_0 = v30.TreasureID;
        for _, v42 in ipairs(l_Treasures_0) do
            if v42 == l_TreasureID_0 then
                v37.Transparency = 0.7;
                if not v30.Transparent then
                    v31.Transparency = v37.Transparency;
                end;
                v31.FrontDecal.Transparency = v37.Transparency;
                v31.BackDecal.Transparency = v37.Transparency;
                if v31:FindFirstChild("Sparkles") then
                    v31.Sparkles:Destroy();
                end;
            end;
        end;
    end;
    v29[v30.ID] = v37;
end;
v0.Destroy = function(v43) --[[ Line: 260 ]] --[[ Name: Destroy ]]
    -- upvalues: v29 (ref)
    local v44 = v29[v43];
    if not v44 then
        return;
    else
        for _, v46 in ipairs(v44.Tweens) do
            v46:Cancel();
            v46:Destroy();
        end;
        v44.Body:Destroy();
        v29[v43] = nil;
        return;
    end;
end;
v0.AnimateCollect = function(v47) --[[ Line: 279 ]] --[[ Name: AnimateCollect ]]
    -- upvalues: v29 (ref), v19 (copy), v3 (copy), l_TweenService_0 (copy), v17 (copy), v18 (copy)
    local l_ID_0 = v47.ID;
    local v49 = v29[l_ID_0];
    if not v49 then
        return;
    else
        for _, v51 in ipairs(v49.Tweens) do
            v51:Cancel();
        end;
        local l_Body_1 = v49.Body;
        if v47.Sound then
            local l_Sound_1 = Instance.new("Sound");
            l_Sound_1.SoundId = v47.Sound.ID;
            l_Sound_1.Volume = v47.Sound.Volume;
            l_Sound_1.PlaybackSpeed = v47.Sound.Speed;
            if v47.Sound.Long then
                require(game.ReplicatedStorage.SoundTools).Play(l_Sound_1, v49.Body.Position, 2, true);
            else
                l_Sound_1.Parent = l_Body_1;
                l_Sound_1:Play();
            end;
        end;
        local v54 = {
            CFrame = (l_Body_1.CFrame + Vector3.new(0, 3.5, 0, 0)) * v19, 
            Size = v3
        };
        local v55 = l_TweenService_0:Create(l_Body_1, v17, v54);
        if not v49.Transparent then
            l_Body_1.Transparency = 0;
        end;
        l_Body_1.FrontDecal.Transparency = 0;
        l_Body_1.BackDecal.Transparency = 0;
        local v56 = l_TweenService_0:Create(l_Body_1, v18, {
            Transparency = 1, 
            Size = Vector3.new(0, 0, 0, 0)
        });
        v55.Completed:connect(function() --[[ Line: 367 ]]
            -- upvalues: v56 (copy), l_Body_1 (copy)
            v56:Play();
            v56.Completed:connect(function() --[[ Line: 369 ]]
                -- upvalues: l_Body_1 (ref)
                l_Body_1:Destroy();
            end);
        end);
        v55:Play();
        v29[l_ID_0] = nil;
        return;
    end;
end;
v0.Init = function() --[[ Line: 381 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("CollectibleEvent", function(v57, v58) --[[ Line: 386 ]]
        -- upvalues: v0 (ref)
        if v57 == "Spawn" then
            v0.Spawn(v58);
            return;
        elseif v57 == "Collect" then
            v0.AnimateCollect(v58);
            return;
        else
            if v57 == "Destroy" then
                v0.Destroy(v58);
            end;
            return;
        end;
    end);
    task.spawn(function() --[[ Line: 398 ]]
        -- upvalues: v0 (ref)
        while true do
            wait(0.03333333333333333);
            v0.Update();
        end;
    end);
end;
v0.Update = function() --[[ Line: 410 ]] --[[ Name: Update ]]
    -- upvalues: v29 (ref)
    local l_Value_0 = game.Workspace.ServerTick.Value;
    local v60 = {};
    for v61, v62 in pairs(v29) do
        if v62.Dur and v62.Body and v62.Body.Parent then
            local v63 = l_Value_0 - v62.SpawnTime;
            if v62.Dur <= v63 then
                v62.Body.Transparency = 1;
                v62.Body:Destroy();
                v62.Body = nil;
            else
                if v62.Dur - 2 < v63 then
                    local v64 = (v63 - (v62.Dur - 2)) / 2;
                    local v65 = v62.Transparency or 0;
                    v62.Body.Transparency = 0.75 * v64 * (1 - v65);
                    local v66 = 0.4 * v64 * (1 - v65);
                    if v62.Body:FindFirstChild("FrontDecal") then
                        v62.Body.FrontDecal.Transparency = v66;
                    end;
                    if v62.Body:FindFirstChild("BackDecal") then
                        v62.Body.BackDecal.Transparency = v66;
                    end;
                end;
                v60[v61] = v62;
            end;
        else
            v60[v61] = v62;
        end;
    end;
    v29 = v60;
end;
return v0;