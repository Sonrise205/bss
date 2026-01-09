local v0 = {};
local v1 = {};
local v2 = {};
local v3 = require(game.ReplicatedStorage.Beequips.BeequipTypes);
local v4 = 0;
v0.INITIATED = false;
v0.VISIBLE = false;
local l_TweenService_0 = game:GetService("TweenService");
local v6 = TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local v7 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local v8 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
local v9 = UDim2.new(0, 0, 0, 0);
local l_Size_0 = script.BeequipAttachPart.BeequipAttach.BillboardGui.Frame.ImageLabel.Size;
local v11 = UDim2.new(l_Size_0.X.Scale * 1.33, 0, l_Size_0.Y.Scale * 1.33, 0);
local v12 = {};
v12.__index = v12;
v12.GetBillboard = function(v13) --[[ Line: 38 ]] --[[ Name: GetBillboard ]]
    return v13.Attach.BillboardGui;
end;
v12.GetFrame = function(v14) --[[ Line: 42 ]] --[[ Name: GetFrame ]]
    return v14.Attach.BillboardGui.Frame;
end;
v12.GetIcon = function(v15) --[[ Line: 46 ]] --[[ Name: GetIcon ]]
    return v15.Attach.BillboardGui.Frame.ImageLabel;
end;
v12.CancelRotation = function(v16) --[[ Line: 50 ]] --[[ Name: CancelRotation ]]
    if v16.TweenRotate then
        v16.TweenRotate:Cancel();
        v16.TweenRotate:Destroy();
        v16.TweenRotate = nil;
        v16:GetFrame().Rotation = 0;
    end;
end;
local v17 = 0;
local function v39(v18, v19) --[[ Line: 65 ]] --[[ Name: _privateUpdate ]]
    -- upvalues: v17 (ref), v1 (copy), v2 (copy), v0 (copy), v12 (copy), l_TweenService_0 (copy), v6 (copy), v9 (copy), v3 (copy), v7 (copy), l_Size_0 (copy), v4 (ref)
    local v20 = not v18;
    v17 = v17 + 1;
    local l_v17_0 = v17;
    local l_Honeycombs_0 = workspace:WaitForChild("Honeycombs");
    for _, v24 in ipairs(l_Honeycombs_0:GetChildren()) do
        local l_Cells_0 = v24:WaitForChild("Cells");
        for v26, v27 in ipairs(l_Cells_0:GetChildren()) do
            local l_Value_0 = v27.BeequipType.Value;
            local v29 = v1[v27] or "None";
            if v19 or l_Value_0 ~= v29 then
                v1[v27] = l_Value_0;
                local v30 = v2[v27];
                if not v30 then
                    local v31 = script.BeequipAttachPart.BeequipAttach:Clone();
                    v31.BillboardGui.Frame.Visible = v0.VISIBLE;
                    v31.Parent = v27.Backplate;
                    v30 = {
                        Attach = v31, 
                        Tweens = {}
                    };
                    setmetatable(v30, v12);
                    v2[v27] = v30;
                end;
                if #v30.Tweens > 0 then
                    for _, v33 in ipairs(v30.Tweens) do
                        v33:Cancel();
                        v33:Destroy();
                    end;
                end;
                v30.Tweens = {};
                local l_ImageLabel_0 = v30.Attach.BillboardGui.Frame.ImageLabel;
                do
                    local l_v30_0 = v30;
                    if l_Value_0 == "None" then
                        if v0.VISIBLE then
                            local v36 = l_TweenService_0:Create(l_ImageLabel_0, v6, {
                                Size = v9
                            });
                            v36.Completed:Connect(function(v37) --[[ Line: 122 ]]
                                -- upvalues: l_v30_0 (ref)
                                if v37 == Enum.PlaybackState.Completed then
                                    l_v30_0.Attach.BillboardGui.Frame.ImageLabel.Visible = false;
                                end;
                            end);
                            v36:Play();
                            table.insert(l_v30_0.Tweens, v36);
                        else
                            l_ImageLabel_0.Visible = false;
                        end;
                    else
                        l_ImageLabel_0.Image = v3.Get(l_Value_0).Icon;
                        if v0.VISIBLE then
                            l_ImageLabel_0.Size = v9;
                            local v38 = l_TweenService_0:Create(l_ImageLabel_0, v7, {
                                Size = l_Size_0
                            });
                            v38:Play();
                            table.insert(l_v30_0.Tweens, v38);
                        else
                            l_ImageLabel_0.Size = l_Size_0;
                        end;
                        l_ImageLabel_0.Visible = true;
                    end;
                end;
            end;
            if v20 and v26 % 5 == 0 then
                wait(0.05);
                if v17 ~= l_v17_0 then
                    return;
                end;
            end;
        end;
        if v20 then
            wait(0.1);
            if v17 ~= l_v17_0 then
                return;
            end;
        end;
    end;
    v4 = tick();
end;
v0.Update = function(v40, v41) --[[ Line: 174 ]] --[[ Name: Update ]]
    -- upvalues: v39 (copy)
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 176 ]]
        -- upvalues: v39 (ref), v40 (copy), v41 (copy)
        v39(v40, v41);
    end);
    if not l_status_0 then
        warn("BeequipHiveView update errored: " .. l_result_0);
    end;
end;
v0.SetVisible = function(v44) --[[ Line: 182 ]] --[[ Name: SetVisible ]]
    -- upvalues: v0 (copy), v2 (copy)
    if v44 == v0.VISIBLE then
        return;
    else
        v0.VISIBLE = v44;
        for _, v46 in pairs(v2) do
            v46.Attach.BillboardGui.Frame.Visible = v44;
        end;
        return;
    end;
end;
v0.Init = function() --[[ Line: 192 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    if v0.INITIATED then
        return;
    else
        v0.INITIATED = true;
        v0.Update(true, false);
        spawn(function() --[[ Line: 199 ]]
            -- upvalues: v0 (ref)
            while wait(1) do
                pcall(function() --[[ Line: 203 ]]
                    -- upvalues: v0 (ref)
                    v0.Update(false, false);
                end);
            end;
        end);
        return;
    end;
end;
local function _(v47, v48) --[[ Line: 213 ]] --[[ Name: getCellManager ]]
    -- upvalues: v2 (copy)
    local v49 = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerCell(v47, v48);
    if not v49 then
        return;
    else
        local l_Body_0 = v49.Body;
        if not l_Body_0 then
            return;
        else
            return v2[l_Body_0];
        end;
    end;
end;
v0.HighlightCell = function(v52, v53) --[[ Line: 226 ]] --[[ Name: HighlightCell ]]
    -- upvalues: v2 (copy), v11 (copy), l_TweenService_0 (copy), v8 (copy)
    local v54 = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerCell(v52, v53);
    local v55;
    if not v54 then
        v55 = nil;
    else
        local l_Body_1 = v54.Body;
        v55 = if not l_Body_1 then nil else v2[l_Body_1];
    end;
    if not v55 then
        return;
    else
        v55:CancelRotation();
        local l_v55_Frame_0 = v55:GetFrame();
        l_v55_Frame_0.Size = v11;
        l_v55_Frame_0.Rotation = -5;
        v55.TweenRotate = l_TweenService_0:Create(l_v55_Frame_0, v8, {
            Rotation = 5
        });
        v55.TweenRotate:Play();
        v55:GetBillboard().AlwaysOnTop = true;
        return;
    end;
end;
v0.UnhighlightCell = function(v58, v59) --[[ Line: 246 ]] --[[ Name: UnhighlightCell ]]
    -- upvalues: v2 (copy), l_Size_0 (copy)
    local v60 = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerCell(v58, v59);
    local v61;
    if not v60 then
        v61 = nil;
    else
        local l_Body_2 = v60.Body;
        v61 = if not l_Body_2 then nil else v2[l_Body_2];
    end;
    if not v61 then
        return;
    else
        v61:CancelRotation();
        v61:GetBillboard().AlwaysOnTop = false;
        v61:GetFrame().Size = l_Size_0;
        return;
    end;
end;
return v0;