local v0 = {};
local _ = require(game.ReplicatedStorage.ParticleTools);
local l_TweenService_0 = game:GetService("TweenService");
local v3 = require(game.ReplicatedStorage.Utils.Easing);
local _ = function(_) --[[ Line: 13 ]] --[[ Name: elasticEaseOut ]]
    -- upvalues: v3 (copy)
    return v3.inElastic();
end;
local v6 = {};
local v7 = {};
local v8 = {};
local function _(v9) --[[ Line: 44 ]] --[[ Name: destroyBubble ]]
    -- upvalues: v6 (copy)
    local v10 = v6[v9];
    if not v10 then
        return;
    else
        v10.Part:Destroy();
        v6[v9] = nil;
        return;
    end;
end;
local function v25(v12, v13) --[[ Line: 55 ]] --[[ Name: spawnBubble ]]
    -- upvalues: l_TweenService_0 (copy), v6 (copy), v0 (copy)
    local l_Pos_0 = v13.Pos;
    local v15 = v13.Radius or 8;
    local v16 = v13.Dur or 4;
    local v17 = script.Bubble:Clone();
    v17.Position = l_Pos_0;
    v17.Size = Vector3.new(0.5, 0.5, 0.5, 0);
    local v18 = {
        ID = v12, 
        Pos = l_Pos_0, 
        SetId = v13.SetId, 
        Dur = v16, 
        Radius = v15, 
        Part = v17
    };
    v17.Parent = game.Workspace.Particles;
    local v19 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
    local v20 = Vector3.new(v15 * 2, v15 * 2, v15 * 2);
    l_TweenService_0:Create(v17, v19, {
        Size = v20
    }):Play();
    local v21 = TweenInfo.new(v16, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    local v22 = l_TweenService_0:Create(v17, v21, {
        Transparency = 0.8
    });
    v22.Completed:Connect(function() --[[ Line: 91 ]]
        -- upvalues: v12 (copy), v6 (ref)
        local l_v12_0 = v12;
        local v24 = v6[l_v12_0];
        if not v24 then
            return;
        else
            v24.Part:Destroy();
            v6[l_v12_0] = nil;
            return;
        end;
    end);
    v22:Play();
    v6[v12] = v18;
    if v13.Gold then
        v0.MakeGold(v18.ID);
    end;
    return v18;
end;
local function v33(v26) --[[ Line: 111 ]] --[[ Name: popBubble ]]
    -- upvalues: v6 (copy), v8 (copy), v7 (copy)
    local v27 = v6[v26];
    if not v27 then
        return;
    else
        local l_SetId_0 = v27.SetId;
        local v29 = 1;
        if l_SetId_0 then
            local v30 = (v8[l_SetId_0] or 0) + 1;
            v8[l_SetId_0] = v30;
            v29 = v30;
            if not v7[l_SetId_0] then
                v7[l_SetId_0] = time();
                spawn(function() --[[ Line: 132 ]]
                    -- upvalues: v27 (copy), v8 (ref), l_SetId_0 (copy), v7 (ref)
                    wait(v27.Dur or 10);
                    v8[l_SetId_0] = nil;
                    v7[l_SetId_0] = nil;
                end);
            end;
        else
            v29 = math.random(3);
        end;
        local v31 = script.PopSound:Clone();
        v31.PlaybackSpeed = (v29 - 1) * 0.25 + 1;
        v31.TimePosition = 0.8;
        require(game.ReplicatedStorage.SoundTools).Play(v31, v27.Pos);
        require(script.Parent).ClientRun("OrbExplode", {
            Pos = v27.Pos, 
            Radius = v27.Radius * 1.5, 
            Color = v27.Part.Color, 
            Dur = 0.5
        });
        local v32 = v6[v26];
        if not v32 then
            return;
        else
            v32.Part:Destroy();
            v6[v26] = nil;
            return;
        end;
    end;
end;
local function v36(v34) --[[ Line: 189 ]] --[[ Name: makeGold ]]
    -- upvalues: v6 (copy)
    local v35 = v6[v34];
    if not v35 then
        return;
    elseif v35.Gold then
        return;
    else
        require(script.Parent).ClientRun("SpotlightBeam", {
            Pos = v35.Pos, 
            Radius = v35.Radius * 0.75, 
            Height = 9, 
            Color = Color3.fromRGB(147, 122, 49), 
            Reverse = true, 
            Dur = 0.25
        });
        v35.Gold = true;
        v35.Part.Color = script.GoldBubble.Color;
        v35.Part.Reflectance = script.GoldBubble.Reflectance;
        script.GoldBubble.Sparkles:Clone().Parent = v35.Part;
        return;
    end;
end;
v0.MakeGold = v36;
return function(v37) --[[ Line: 222 ]] --[[ Name: run ]]
    -- upvalues: v25 (copy), v33 (copy), v36 (copy)
    local l_ID_0 = v37.ID;
    local v39 = v37.Action or "Spawn";
    if v39 == "Spawn" then
        v25(l_ID_0, v37);
        return;
    elseif v39 == "Pop" then
        v33(l_ID_0);
        return;
    else
        if v39 == "TurnGold" then
            v36(l_ID_0);
        end;
        return;
    end;
end;