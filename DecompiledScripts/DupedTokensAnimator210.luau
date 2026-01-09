local v0 = {
    CHARGE_TIME = 1
};
local l_Folder_0 = Instance.new("Folder");
l_Folder_0.Name = "DupedTokens";
l_Folder_0.Parent = game.Workspace.Camera;
local l_TweenService_0 = game:GetService("TweenService");
local v3 = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
local _ = {
    Rotation = Vector3.new(0, 360, 0, 0)
};
local _ = TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local v6 = TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local _ = TweenInfo.new(0.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local v8 = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false);
local _ = CFrame.fromEulerAnglesXYZ(0, 0, 1.5707963267948966);
local _ = CFrame.fromEulerAnglesXYZ(3.141592653589793, 0, 0);
local v11 = nil;
local v12 = {};
local v13 = {};
local v14 = 0;
getServerTime = function() --[[ Line: 49 ]] --[[ Name: getServerTime ]]
    return workspace.ServerTime.Value;
end;
v0.Init = function() --[[ Line: 53 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    local v15 = require(game.ReplicatedStorage.Events);
    v15.ClientListen("DupedTokenCreate", function(v16) --[[ Line: 59 ]]
        -- upvalues: v0 (ref)
        v0.Spawn(v16);
    end);
    v15.ClientListen("DupedTokenDestroy", function(v17, v18) --[[ Line: 63 ]]
        -- upvalues: v0 (ref)
        v0.Destroy(v17, v18);
    end);
    v15.ClientListen("DupedTokenCharge", function(v19, _) --[[ Line: 67 ]]
        -- upvalues: v0 (ref)
        v0.Charge(v19);
    end);
    v15.ClientListen("DupedTokenUncharge", function(v21) --[[ Line: 71 ]]
        -- upvalues: v0 (ref)
        v0.Uncharge(v21);
    end);
end;
v0.InitAnim = function() --[[ Line: 78 ]] --[[ Name: InitAnim ]]
    -- upvalues: v11 (ref), v14 (ref), v13 (copy), v0 (copy)
    if v11 then
        return;
    else
        local l_RunService_0 = game:GetService("RunService");
        local v23 = 0;
        v11 = l_RunService_0.RenderStepped:Connect(function(v24) --[[ Line: 87 ]]
            -- upvalues: v23 (ref), v14 (ref), v11 (ref), v13 (ref), v0 (ref)
            v23 = v23 + v24;
            if v23 < 0.006944444444444444 then
                return;
            else
                v23 = 0;
                if v14 <= 0 then
                    v11:Disconnect();
                    v11 = nil;
                    return;
                else
                    local v25 = time();
                    for v26, _ in pairs(v13) do
                        local v28 = math.clamp((v25 - v26.ChargeStartTime) * 1, 0, 1);
                        v0.SetChargePercent(v26, v28);
                    end;
                    return;
                end;
            end;
        end);
        return;
    end;
end;
local v29 = Color3.fromRGB(255, 0, 255);
local v30 = Color3.fromRGB(0, 0, 0);
local v31 = Color3.fromRGB(0, 0, 0);
v0.SetChargePercent = function(v32, v33) --[[ Line: 113 ]] --[[ Name: SetChargePercent ]]
    -- upvalues: v31 (copy), v30 (copy)
    local l_Gui_0 = v32.Gui;
    local l_FrontCircle1_0 = l_Gui_0.FrontCircle1;
    local l_FrontCircle2_0 = l_Gui_0.FrontCircle2;
    v32.FrontGui.Smile.ImageTransparency = 1 - v33;
    if v33 < 0.5 then
        l_FrontCircle2_0.ImageColor3 = v31;
        l_FrontCircle2_0.Rotation = 180;
        l_FrontCircle1_0.Rotation = 180 + 180 * (v33 * 2);
        return;
    else
        l_FrontCircle2_0.ImageColor3 = v30;
        l_FrontCircle2_0.Rotation = 0;
        l_FrontCircle1_0.Rotation = 180 - 180 * ((v33 - 0.5) * 2);
        return;
    end;
end;
v0.Spawn = function(v37) --[[ Line: 132 ]] --[[ Name: Spawn ]]
    -- upvalues: l_Folder_0 (copy), v3 (copy), l_TweenService_0 (copy), v6 (copy), v12 (copy), v0 (copy)
    local l_SourcePos_0 = v37.SourcePos;
    if l_SourcePos_0 then
        require(game.ReplicatedStorage.ParticleTools):MakeGlichTrail(l_SourcePos_0, v37.Pos, 0.1);
    end;
    local v39 = script.C:Clone();
    v39.Anchored = true;
    v39.Color = v37.Color;
    v39.FrontDecal.Texture = v37.Icon;
    v39.BackDecal.Texture = v37.Icon;
    v39.CFrame = CFrame.new(v37.Pos) * CFrame.fromEulerAnglesXYZ(0, math.rad(math.random() * 360), 0);
    if v37.Glow then
        v39.Material = Enum.Material.Neon;
    end;
    if v37.IconColor then
        v39.FrontDecal.Color3 = v37.IconColor;
        v39.BackDecal.Color3 = v37.IconColor;
    end;
    v39.Parent = l_Folder_0;
    local v40 = math.max(0, v37.EndTime - getServerTime());
    local v41 = {};
    local v42 = {
        CFrame = v39.CFrame * v3
    };
    local v43 = l_TweenService_0:Create(v39, v6, v42);
    v43:Play();
    v41[1] = v43;
    local v44 = l_TweenService_0:Create(v39, TweenInfo.new(v40, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0.75
    });
    v44:Play();
    v41[2] = v44;
    local _ = v37.ID;
    local v46 = {
        Body = v39, 
        Gui = v39.Attachment.BillboardGuiBack, 
        FrontGui = v39.Attachment.BillboardGuiFront, 
        Dur = v37.Dur, 
        SpawnTime = v37.SpawnTime, 
        ChargeStartTime = nil, 
        Tweens = v41
    };
    v12[v37.ID] = v46;
    v0.SetChargePercent(v46, 0);
    require(game.ReplicatedStorage.GlitchFX).AuraAroundToken(v46.Body, 2, nil, 10);
end;
v0.Destroy = function(v47, v48) --[[ Line: 243 ]] --[[ Name: Destroy ]]
    -- upvalues: v12 (copy), v13 (copy), v29 (copy), l_TweenService_0 (copy), v8 (copy)
    local v49 = v12[v47];
    if not v49 then
        return;
    else
        v12[v47] = nil;
        v13[v49] = nil;
        for _, v51 in ipairs(v49.Tweens) do
            v51:Cancel();
            v51:Destroy();
        end;
        if v48 then
            v49.Body.Transparency = 0;
            require(game.ReplicatedStorage.GlitchFX).AuraAroundToken(v49.Body:Clone(), 2, nil, 10);
            v49.Gui.BackCircle.ImageColor3 = v29;
            v49.Gui.FrontCircle1.ImageTransparency = 1;
            v49.Gui.FrontCircle2.ImageTransparency = 1;
            v49.FrontGui.Smile.ImageColor3 = v29;
            v49.FrontGui.Smile.ImageTransparency = 0;
            local v52 = l_TweenService_0:Create(v49.Body, v8, {
                Size = Vector3.new(0, 0, 0, 0)
            });
            v52:Play();
            spawn(function() --[[ Line: 267 ]]
                -- upvalues: v49 (copy), v52 (copy)
                wait(0.75);
                v49.Body:Destroy();
                v52:Destroy();
            end);
            return;
        else
            v49.Body:Destroy();
            return;
        end;
    end;
end;
v0.Charge = function(v53) --[[ Line: 279 ]] --[[ Name: Charge ]]
    -- upvalues: v12 (copy), v13 (copy), v14 (ref), v0 (copy)
    local v54 = v12[v53];
    if not v54 then
        return;
    elseif v54.ChargeStartTime then
        return;
    else
        v54.ChargeStartTime = time();
        v13[v54] = true;
        v14 = v14 + 1;
        v0.InitAnim();
        return;
    end;
end;
v0.Uncharge = function(v55) --[[ Line: 298 ]] --[[ Name: Uncharge ]]
    -- upvalues: v12 (copy), v13 (copy), v14 (ref), v0 (copy)
    local v56 = v12[v55];
    if not v56 then
        return;
    elseif not v56.ChargeStartTime then
        return;
    else
        v56.ChargeStartTime = nil;
        v13[v56] = nil;
        v14 = v14 - 0;
        v0.SetChargePercent(v56, 0);
        return;
    end;
end;
return v0;