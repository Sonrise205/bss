local v0 = {};
v0.__index = v0;
local l_TweenService_0 = game:GetService("TweenService");
local v2 = script.GuiTile:Clone();
v0.new = function(v3) --[[ Line: 16 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v3 then
        v3 = {};
    end;
    local v4 = {};
    setmetatable(v4, v0);
    v4.Alive = true;
    v4.Grid = nil;
    v4.InputActive = true;
    v4.Flipped = false;
    v4.Obj = v2:Clone();
    v4.StageGrow = v4.Obj.StageGrow;
    v4.StagePop = v4.StageGrow.StagePop;
    v4.StageFlip = v4.StagePop.StageFlip;
    v4.Card = v4.StageFlip.ObjCard;
    v4.Border = v4.Card.ObjBorder;
    v4.Content = v4.Card.ObjContent;
    v4.Button = v4.Card.ObjButton;
    v4.Button.Visible = false;
    v4.FreezeHoverGrowth = false;
    v4.FlipTween = nil;
    v4.FlipHidden = false;
    v4.FlippedGoal = false;
    v4.LastFlippedPercent = 0;
    v4.FlippedPercent = Instance.new("NumberValue");
    v4.FlippedPercent:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 72 ]]
        -- upvalues: v4 (copy)
        if not v4.Alive then
            return;
        else
            v4:SetFlippedPercent(v4.FlippedPercent.Value);
            return;
        end;
    end);
    v4:SetColor(v3.Color or Color3.fromRGB(255, 255, 255));
    return v4;
end;
v0.GetCard = function(v5) --[[ Line: 84 ]] --[[ Name: GetCard ]]
    return v5.Card;
end;
v0.SetCount = function(v6, v7) --[[ Line: 89 ]] --[[ Name: SetCount ]]
    if not v6.CountLbl then
        v6.CountLbl = script.TextCount:Clone();
        v6.CountLbl.Parent = v6.Content:FindFirstChild("ObjImage");
    end;
    v6.CountLbl.Text = "x" .. v7;
end;
v0.GetBorder = function(v8) --[[ Line: 100 ]] --[[ Name: GetBorder ]]
    return v8.Border;
end;
v0.GetContent = function(v9) --[[ Line: 104 ]] --[[ Name: GetContent ]]
    return v9.Content;
end;
v0.SetImage = function(v10, v11) --[[ Line: 108 ]] --[[ Name: SetImage ]]
    v10.Content.ObjImage.Image = v11;
end;
v0.SetImageTransparency = function(v12, v13) --[[ Line: 112 ]] --[[ Name: SetImageTransparency ]]
    v12.Content.ObjImage.ImageTransparency = v13;
end;
v0.SetSize = function(v14, v15) --[[ Line: 117 ]] --[[ Name: SetSize ]]
    v14.Obj.Size = v15;
end;
v0.SetInputActive = function(v16, v17) --[[ Line: 121 ]] --[[ Name: SetInputActive ]]
    v16.InputActive = v17;
end;
v0.OnClick = function(v18, v19) --[[ Line: 125 ]] --[[ Name: OnClick ]]
    v18.Button.Visible = true;
    v18.Button.Activated:Connect(function(_) --[[ Line: 129 ]]
        -- upvalues: v18 (copy), v19 (copy)
        if not v18:CheckInputActive() then
            return;
        else
            v19();
            return;
        end;
    end);
end;
v0.SetRotation = function(v21, v22) --[[ Line: 137 ]] --[[ Name: SetRotation ]]
    v21.StageGrow.Rotation = v22;
end;
v0.AnimSway = function(v23, v24, v25, v26) --[[ Line: 144 ]] --[[ Name: AnimSway ]]
    if not v24 then
        v24 = 0.4;
    end;
    if not v25 then
        v25 = 30;
    end;
    local v27 = (v23.SwayAnimId or 0) + 1;
    v23.SwayAnimId = v27;
    local v28 = nil;
    local v29 = 0;
    if not v26 then
        v26 = 0;
    end;
    local function v37(v30) --[[ Line: 160 ]] --[[ Name: updateSway ]]
        -- upvalues: v29 (ref), v26 (ref), v23 (copy), v24 (ref), v27 (copy), v28 (ref), v25 (ref)
        v29 = v29 + v30;
        if v29 < v26 then
            return;
        else
            local v31 = v29 - v26;
            if not v23.Alive or v24 <= v31 or v23.SwayAnimId ~= v27 then
                v23:SetRotation(0);
                v28:Disconnect();
                return;
            else
                local v32 = v31 / v24;
                local v33 = nil;
                if v32 < 0.25 then
                    local v34 = v32 / 0.25;
                    v34 = v34 * v34;
                    v33 = -v25 * v34;
                elseif v32 < 0.75 then
                    local v35 = (v32 - 0.25) / 0.5;
                    v35 = v35 * v35;
                    v33 = -v25 + v25 * 2 * v35;
                else
                    local v36 = (v32 - 0.75) / 0.25;
                    v36 = v36 * v36;
                    v33 = v25 - v25 * v36;
                end;
                v23:SetRotation(v33);
                return;
            end;
        end;
    end;
    v28 = game:GetService("RunService").RenderStepped:Connect(v37);
end;
v0.CheckInputActive = function(v38) --[[ Line: 213 ]] --[[ Name: CheckInputActive ]]
    if not v38.InputActive then
        return false;
    elseif v38.Slot then
        return v38.Slot:CheckInputActive();
    else
        return true;
    end;
end;
v0.SetFreezeHoverGrow = function(v39, v40) --[[ Line: 225 ]] --[[ Name: SetFreezeHoverGrow ]]
    v39.FreezeHoverGrow = v40;
end;
v0.HoverGrow = function(v41) --[[ Line: 229 ]] --[[ Name: HoverGrow ]]
    v41.StageGrow:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true);
end;
v0.HoverShrink = function(v42) --[[ Line: 239 ]] --[[ Name: HoverShrink ]]
    v42.StageGrow:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true);
end;
v0.GrowOnHover = function(v43, v44) --[[ Line: 250 ]] --[[ Name: GrowOnHover ]]
    local v45 = v43.GrowOnHoverListeners ~= nil;
    if v44 == v45 then
        return;
    elseif v45 then
        for _, v47 in ipairs(v43.GrowOnHoverListeners) do
            v47:Disconnect();
        end;
        v43.GrowOnHoverListners = nil;
        return;
    else
        local v48 = {};
        v43.GrowOnHoverListeners = v48;
        table.insert(v48, v43.StageGrow.MouseEnter:Connect(function(_, _) --[[ Line: 267 ]]
            -- upvalues: v43 (copy)
            if not v43:CheckInputActive() then
                return;
            elseif v43.FreezeHoverGrow then
                return;
            else
                v43:HoverGrow();
                return;
            end;
        end));
        table.insert(v48, v43.StageGrow.MouseLeave:Connect(function(_, _) --[[ Line: 273 ]]
            -- upvalues: v43 (copy)
            if v43.FreezeHoverGrow then
                return;
            else
                v43:HoverShrink();
                return;
            end;
        end));
        return;
    end;
end;
v0.IsInWorkspace = function(_) --[[ Line: 284 ]] --[[ Name: IsInWorkspace ]]
    return true;
end;
v0.Pop = function(v54, v55, v56) --[[ Line: 290 ]] --[[ Name: Pop ]]
    if not v54:IsInWorkspace() then
        return;
    else
        local l_StagePop_0 = v54.StagePop;
        l_StagePop_0.Size = v55 or UDim2.new(0.7, 0, 0.7, 0);
        l_StagePop_0:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, v56 or 0.7, true);
        return;
    end;
end;
v0.SetFlippedPercent = function(v58, v59) --[[ Line: 305 ]] --[[ Name: SetFlippedPercent ]]
    if v59 == v58.LastFlippedPercent then
        return;
    else
        v58.LastFlippedPercent = v59;
        local v60 = math.abs(v59 - 0.5) * 2;
        v58.StageFlip.Size = UDim2.new(v60, 0, 1, 0);
        local v61 = v59 >= 0.5;
        if v61 ~= v58.FlipHidden then
            v58.FlipHidden = v61;
            if v61 then
                v58.Content.Visible = false;
                v58.Border.Visible = false;
                v58.Card.ImageColor3 = v58.BGColorClosed;
                return;
            else
                v58.Content.Visible = true;
                v58.Border.Visible = true;
                v58.Card.ImageColor3 = v58.BGColorOpen;
            end;
        end;
        return;
    end;
end;
v0.SetColor = function(v62, v63) --[[ Line: 347 ]] --[[ Name: SetColor ]]
    v62.Color = v63;
    v62.BGColorOpen = v62.Color:lerp(Color3.fromRGB(0, 0, 0), 0.1);
    v62.BGColorClosed = v62.Color;
    v62.Border.ImageColor3 = v62.Color;
    if v62.Flipped then
        v62.Card.ImageColor3 = v62.BGColorClosed;
        return;
    else
        v62.Card.ImageColor3 = v62.BGColorOpen;
        return;
    end;
end;
v0.SetPosition = function(v64, v65) --[[ Line: 364 ]] --[[ Name: SetPosition ]]
    v64.Obj.Position = v65;
end;
v0.GetObj = function(v66) --[[ Line: 370 ]] --[[ Name: GetObj ]]
    return v66.Obj;
end;
v0.GetSlot = function(v67) --[[ Line: 375 ]] --[[ Name: GetSlot ]]
    return v67.Slot;
end;
v0.SetSlot = function(v68, v69) --[[ Line: 380 ]] --[[ Name: SetSlot ]]
    v68.Slot = v69;
end;
v0.AddContent = function(v70, v71) --[[ Line: 384 ]] --[[ Name: AddContent ]]
    v71.Parent = v70.Content;
end;
v0.CancelFlipTween = function(v72) --[[ Line: 391 ]] --[[ Name: CancelFlipTween ]]
    if not v72.FlipTween then
        return;
    else
        v72.FlipTween:Pause();
        v72.FlipTween = nil;
        return;
    end;
end;
v0.StartFlipTween = function(v73, v74, v75) --[[ Line: 397 ]] --[[ Name: StartFlipTween ]]
    -- upvalues: l_TweenService_0 (copy)
    v73:CancelFlipTween();
    if v75 then
        v73.FlippedPercent.Value = v74;
        return;
    else
        local v76 = math.abs(v74 - 0.5) * 2 * 0.2;
        local v77 = TweenInfo.new(v76, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        local v78 = l_TweenService_0:Create(v73.FlippedPercent, v77, {
            Value = v74
        });
        v78.Completed:Connect(function(_) --[[ Line: 411 ]]
            -- upvalues: v73 (copy), v78 (copy)
            if v73.FlipTween == v78 then
                v73.FlipTween = nil;
            end;
        end);
        v73.FlipTween = v78;
        v78:Play();
        return;
    end;
end;
v0.FlipUp = function(v80, v81) --[[ Line: 420 ]] --[[ Name: FlipUp ]]
    if not v80.Flipped then
        return;
    else
        v80.Flipped = false;
        v80:StartFlipTween(0, v81);
        return;
    end;
end;
v0.FlipDown = function(v82, v83) --[[ Line: 426 ]] --[[ Name: FlipDown ]]
    if v82.Flipped then
        return;
    else
        v82.Flipped = true;
        v82:StartFlipTween(1, v83);
        return;
    end;
end;
v0.Flip = function(v84) --[[ Line: 434 ]] --[[ Name: Flip ]]
    local v85 = nil;
    if v84.Flipped then
        v84.Flipped = false;
        v85 = 0;
    else
        v84.Flipped = true;
        v85 = 1;
    end;
    v84:StartFlipTween(v85);
end;
v0.Destroy = function(v86) --[[ Line: 450 ]] --[[ Name: Destroy ]]
    if not v86.Alive then
        return;
    else
        v86.Obj:Destroy();
        v86.FlippedPercent:Destroy();
        v86.Alive = false;
        return;
    end;
end;
return v0;