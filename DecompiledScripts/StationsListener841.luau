local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = {};
v0.Actions = v2;
local v3 = {};
local v4 = {};
v2.AnimCreate = function(v5) --[[ Line: 44 ]]
    local l_Model_0 = v5.Model;
    local l_Y_0 = l_Model_0.Pole.Size.Y;
    if not l_Model_0 or not l_Model_0.PrimaryPart then
        return;
    else
        local l_l_Model_0_PrimaryPartCFrame_0 = l_Model_0:GetPrimaryPartCFrame();
        local v9 = l_l_Model_0_PrimaryPartCFrame_0 - Vector3.new(0, l_Y_0, 0);
        l_Model_0:SetPrimaryPartCFrame(v9);
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = v9;
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Value = 0;
        local function _() --[[ Line: 66 ]] --[[ Name: updateSignCF ]]
            -- upvalues: l_NumberValue_0 (copy), l_CFrameValue_0 (copy), l_Model_0 (copy)
            local v12 = CFrame.fromEulerAnglesXYZ(0, math.rad(l_NumberValue_0.Value), 0);
            local v13 = l_CFrameValue_0.Value * v12;
            l_Model_0:SetPrimaryPartCFrame(v13);
        end;
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 73 ]]
            -- upvalues: l_Model_0 (copy), l_NumberValue_0 (copy), l_CFrameValue_0 (copy)
            if not l_Model_0 or not l_Model_0.Parent then
                return;
            else
                local v15 = CFrame.fromEulerAnglesXYZ(0, math.rad(l_NumberValue_0.Value), 0);
                local v16 = l_CFrameValue_0.Value * v15;
                l_Model_0:SetPrimaryPartCFrame(v16);
                return;
            end;
        end);
        local v17 = game:GetService("TweenService"):Create(l_CFrameValue_0, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Value = l_l_Model_0_PrimaryPartCFrame_0
        });
        v17:Play();
        if not v5.Tweens then
            v5.Tweens = {};
        end;
        table.insert(v5.Tweens, v17);
        local v18 = TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
        local _ = {
            Rotation = Vector3.new(0, 360, 0, 0)
        };
        local l_TweenService_0 = game:GetService("TweenService");
        l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 105 ]]
            -- upvalues: l_Model_0 (copy), l_NumberValue_0 (copy), l_CFrameValue_0 (copy)
            if not l_Model_0 or not l_Model_0.Parent then
                return;
            else
                local v21 = CFrame.fromEulerAnglesXYZ(0, math.rad(l_NumberValue_0.Value), 0);
                local v22 = l_CFrameValue_0.Value * v21;
                l_Model_0:SetPrimaryPartCFrame(v22);
                return;
            end;
        end);
        local v23 = l_TweenService_0:Create(l_NumberValue_0, v18, {
            Value = 360
        });
        v23:Play();
        table.insert(v5.Tweens, v23);
        l_Model_0.Sign.SpringSound:Play();
        return;
    end;
end;
v2.AnimDestroy = function(v24) --[[ Line: 120 ]]
    -- upvalues: v3 (ref), v2 (copy)
    local v25 = v3[v24.Id];
    if not v25 then
        return;
    else
        local l_Model_1 = v25.Model;
        local l_Y_1 = l_Model_1.Pole.Size.Y;
        local l_CFrame_0 = l_Model_1.Base.CFrame;
        local v29 = l_CFrame_0 - Vector3.new(0, l_Y_1 * 1.25, 0);
        local l_CFrameValue_1 = Instance.new("CFrameValue");
        l_CFrameValue_1.Value = l_CFrame_0;
        local function _() --[[ Line: 139 ]] --[[ Name: updateSignCF ]]
            -- upvalues: l_CFrameValue_1 (copy), l_Model_1 (copy)
            local l_Value_0 = l_CFrameValue_1.Value;
            if not l_Model_1.Parent or not l_Model_1.PrimaryPart then
                return;
            else
                l_Model_1:SetPrimaryPartCFrame(l_Value_0);
                return;
            end;
        end;
        l_CFrameValue_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 147 ]]
            -- upvalues: l_Model_1 (copy), l_CFrameValue_1 (copy)
            if not l_Model_1 or not l_Model_1.Parent then
                return;
            else
                local l_Value_1 = l_CFrameValue_1.Value;
                if l_Model_1.Parent then
                    if not l_Model_1.PrimaryPart then
                        return;
                    else
                        l_Model_1:SetPrimaryPartCFrame(l_Value_1);
                    end;
                end;
                return;
            end;
        end);
        if v25.Tweens then
            for _, v35 in ipairs(v25.Tweens) do
                v35:Pause();
            end;
        end;
        local v36 = game:GetService("TweenService"):Create(l_CFrameValue_1, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Value = v29
        });
        v36.Completed:Connect(function() --[[ Line: 165 ]]
            -- upvalues: l_Model_1 (copy), v36 (copy), v2 (ref), v25 (copy)
            if not l_Model_1 or not l_Model_1.Parent then
                return;
            else
                l_Model_1:Destroy();
                v36:Destroy();
                v2.Destroy(v25);
                return;
            end;
        end);
        v36:Play();
        return;
    end;
end;
v2.Spawn = function(v37) --[[ Line: 188 ]]
    -- upvalues: v3 (ref), v4 (copy), v2 (copy)
    local l_Targets_0 = v37.Targets;
    local v39 = nil;
    if not l_Targets_0 then
        v39 = true;
    else
        v39 = false;
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        for _, v42 in ipairs(l_Targets_0) do
            if v42 == l_LocalPlayer_0 then
                v39 = true;
                break;
            end;
        end;
    end;
    local v43 = v37.Model:WaitForChild("Base", 0.2);
    if not v43 then
        return;
    else
        local l_Position_0 = v43.Position;
        local v45 = {};
        for _, v47 in pairs(v3) do
            if v47.Model.Parent ~= nil then
                v45[v47.Id] = v47;
                if v39 then
                    local v48 = v47.Model.Base.Position - l_Position_0;
                    local v49 = v37.Radius + v47.Radius;
                    v48 = Vector3.new(v48.X, 0, v48.Z);
                    if v48:Dot(v48) <= v49 * v49 then
                        local v50 = script.LinkBeam:Clone();
                        v50.Attachment0 = v37.Model.Light.Bulb.Attachment;
                        v50.Attachment1 = v47.Model.Light.Bulb.Attachment;
                        v50.Parent = v47.Model;
                    end;
                end;
            elseif v4[v47.Id] then
                v4[v47.Id]:Destroy();
                v4[v47.Id] = nil;
            end;
        end;
        v3 = v45;
        v3[v37.Id] = v37;
        if v39 then
            local v51 = script.AreaRing:Clone();
            local v52 = Vector3.new(v37.Radius * 2, 1, v37.Radius * 2);
            v51.Size = Vector3.new(3, 1, 3, 0);
            local v53 = game:GetService("TweenService"):Create(v51, TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                Size = v52
            });
            v53.Completed:Connect(function() --[[ Line: 287 ]]
                -- upvalues: v53 (copy)
                v53:Destroy();
            end);
            v53:Play();
            v51.Decal.Transparency = 0.75;
            v51.Parent = game.Workspace.Particles;
            local l_Base_0 = v37.Model.Base;
            l_Base_0:GetPropertyChangedSignal("CFrame"):connect(function() --[[ Line: 313 ]]
                -- upvalues: v51 (copy), l_Base_0 (copy)
                if v51.Parent == nil then
                    return;
                else
                    local l_Position_1 = l_Base_0.Position;
                    v51.CFrame = CFrame.new(l_Position_1.X, l_Position_1.Y + 5, l_Position_1.Z);
                    return;
                end;
            end);
            v4[v37.Id] = v51;
        end;
        v2.AnimCreate(v37);
        return;
    end;
end;
v2.Destroy = function(v56) --[[ Line: 345 ]]
    -- upvalues: v4 (copy), v3 (ref)
    if v4[v56.Id] then
        v4[v56.Id]:Destroy();
        v4[v56.Id] = nil;
    end;
    v3[v56.Id] = nil;
    if v56.Tweens then
        for _, v58 in ipairs(v56.Tweens) do
            v58:Destroy();
        end;
    end;
end;
v2.Activate = function(v59) --[[ Line: 369 ]]
    -- upvalues: v4 (copy)
    if v59.Model and v59.Model.Parent then
        local l_Bulb_0 = v59.Model.Light.Bulb;
        l_Bulb_0.Color = Color3.fromRGB(100, 221, 81);
        l_Bulb_0.Transparency = 0;
        l_Bulb_0.Material = Enum.Material.Neon;
    end;
    local v61 = v4[v59.Id];
    if v61 then
        v61.Decal.Transparency = 0;
    end;
end;
v2.Deactivate = function(v62) --[[ Line: 392 ]]
    -- upvalues: v4 (copy)
    if v62.Model and v62.Model.Parent then
        local l_Bulb_1 = v62.Model.Light.Bulb;
        l_Bulb_1.Color = Color3.fromRGB(255, 0, 0);
        l_Bulb_1.Transparency = 0.5;
        l_Bulb_1.Material = Enum.Material.Plastic;
    end;
    local v64 = v4[v62.Id];
    if v64 then
        v64.Decal.Transparency = 0.75;
    end;
end;
v1.ClientListen("StationEvent", function(v65, v66) --[[ Line: 411 ]]
    -- upvalues: v2 (copy)
    if not v2[v66] then
        return;
    else
        v2[v66](v65);
        return;
    end;
end);
return v0;