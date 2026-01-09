local v0 = {};
v0.__index = v0;
local l_TweenService_0 = game:GetService("TweenService");
local v2 = script.GuiTile:Clone();
local v3 = script.GuiTileSimple:Clone();
v0.new = function(v4) --[[ Line: 17 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy), v2 (copy)
    if not v4 then
        v4 = {};
    end;
    local v5 = {};
    setmetatable(v5, v0);
    v5.Alive = true;
    v5.Grid = nil;
    v5.InputActive = true;
    v5.Flipped = false;
    if v4.Simple then
        v5.Simple = true;
        v5.Obj = v3:Clone();
        local l_ObjImage_0 = v5.Obj.ObjImage;
        v5.Image = l_ObjImage_0;
        v5.Content = l_ObjImage_0;
        v5.StageGrow = l_ObjImage_0;
        v5.StagePop = l_ObjImage_0;
    else
        v5.Simple = false;
        v5.Obj = v2:Clone();
        v5.StageGrow = v5.Obj.StageGrow;
        v5.StagePop = v5.StageGrow.StagePop;
        v5.StageFlip = v5.StagePop.StageFlip;
        v5.Card = v5.StageFlip.ObjCard;
        v5.Border = v5.Card.ObjBorder;
        v5.Content = v5.Card.ObjContent;
        v5.Button = v5.Card.ObjButton;
        v5.Image = v5.Content.ObjImage;
        v5.FlipTween = nil;
        v5.FlipHidden = false;
        v5.FlippedGoal = false;
        v5.LastFlippedPercent = 0;
        v5.FlippedPercent = Instance.new("NumberValue");
        v5.FlippedPercent:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 77 ]]
            -- upvalues: v5 (copy)
            if not v5.Alive then
                return;
            else
                v5:SetFlippedPercent(v5.FlippedPercent.Value);
                return;
            end;
        end);
        v5.Button.Visible = false;
    end;
    v5.Overlay = v5.Obj.StageOverlay;
    v5.Backstage = v5.Obj.StageBackstage;
    v5.FreezeHoverGrowth = false;
    v5:SetColor(v4.Color or Color3.fromRGB(255, 255, 255));
    return v5;
end;
v0.GetCard = function(v7) --[[ Line: 103 ]] --[[ Name: GetCard ]]
    return v7.Card;
end;
v0.SetCount = function(v8, v9) --[[ Line: 108 ]] --[[ Name: SetCount ]]
    if not v8.CountLbl then
        v8.CountLbl = script.TextCount:Clone();
        v8.CountLbl.Parent = v8.Image;
    end;
    v8.CountLbl.Text = "x" .. v9;
end;
v0.GetBorder = function(v10) --[[ Line: 119 ]] --[[ Name: GetBorder ]]
    return v10.Border;
end;
v0.GetContent = function(v11) --[[ Line: 123 ]] --[[ Name: GetContent ]]
    return v11.Content;
end;
v0.SetImage = function(v12, v13, v14) --[[ Line: 127 ]] --[[ Name: SetImage ]]
    v12.Image.Image = v13;
    if v14 then
        v12.Image.Size = UDim2.new(v14, 0, v14, 0);
    end;
end;
v0.GetImageObj = function(v15) --[[ Line: 136 ]] --[[ Name: GetImageObj ]]
    return v15.Image;
end;
v0.SetImageTransparency = function(v16, v17) --[[ Line: 140 ]] --[[ Name: SetImageTransparency ]]
    v16.Image.ImageTransparency = v17;
end;
v0.GetImageTransparency = function(v18) --[[ Line: 145 ]] --[[ Name: GetImageTransparency ]]
    return v18.Image.ImageTransparency;
end;
v0.SetSize = function(v19, v20) --[[ Line: 149 ]] --[[ Name: SetSize ]]
    v19.Obj.Size = v20;
end;
v0.SetInputActive = function(v21, v22) --[[ Line: 153 ]] --[[ Name: SetInputActive ]]
    v21.InputActive = v22;
end;
v0.OnClick = function(v23, v24) --[[ Line: 157 ]] --[[ Name: OnClick ]]
    if not v23.Button then
        v23.Button = script.ObjButton:Clone();
        v23.Button.Parent = v23.Obj;
    end;
    v23.Button.Visible = true;
    v23.Button.Activated:Connect(function(_) --[[ Line: 166 ]]
        -- upvalues: v23 (copy), v24 (copy)
        if not v23:CheckInputActive() then
            return;
        else
            v24();
            return;
        end;
    end);
end;
v0.SetRotation = function(v26, v27) --[[ Line: 174 ]] --[[ Name: SetRotation ]]
    if v26.StageGrow then
        v26.StageGrow.Rotation = v27;
        return;
    else
        v26.Image.Rotation = v27;
        return;
    end;
end;
v0.AnimSway = function(v28, v29, v30, v31) --[[ Line: 184 ]] --[[ Name: AnimSway ]]
    if not v29 then
        v29 = 0.4;
    end;
    if not v30 then
        v30 = 30;
    end;
    local v32 = (v28.SwayAnimId or 0) + 1;
    v28.SwayAnimId = v32;
    local v33 = nil;
    local v34 = 0;
    if not v31 then
        v31 = 0;
    end;
    local function v42(v35) --[[ Line: 200 ]] --[[ Name: updateSway ]]
        -- upvalues: v34 (ref), v31 (ref), v28 (copy), v29 (ref), v32 (copy), v33 (ref), v30 (ref)
        v34 = v34 + v35;
        if v34 < v31 then
            return;
        else
            local v36 = v34 - v31;
            if not v28.Alive or v29 <= v36 or v28.SwayAnimId ~= v32 then
                v28:SetRotation(0);
                v33:Disconnect();
                return;
            else
                local v37 = v36 / v29;
                local v38 = nil;
                if v37 < 0.25 then
                    local v39 = v37 / 0.25;
                    v39 = v39 * v39;
                    v38 = -v30 * v39;
                elseif v37 < 0.75 then
                    local v40 = (v37 - 0.25) / 0.5;
                    v40 = v40 * v40;
                    v38 = -v30 + v30 * 2 * v40;
                else
                    local v41 = (v37 - 0.75) / 0.25;
                    v41 = v41 * v41;
                    v38 = v30 - v30 * v41;
                end;
                v28:SetRotation(v38);
                return;
            end;
        end;
    end;
    v33 = game:GetService("RunService").RenderStepped:Connect(v42);
end;
v0.IsolateImage = function(v43) --[[ Line: 253 ]] --[[ Name: IsolateImage ]]
    if v43.Simple then
        return;
    else
        v43.Card.ImageTransparency = 1;
        v43.Card.ObjBorder.Visible = false;
        v43.Button.Visible = false;
        v43.Obj.BackgroundTransparency = 1;
        v43.Obj.BackgroundColor3 = Color3.fromRGB(math.random(255), math.random(255), math.random(255));
        return;
    end;
end;
v0.CheckInputActive = function(v44) --[[ Line: 265 ]] --[[ Name: CheckInputActive ]]
    if not v44.InputActive then
        return false;
    elseif v44.Slot then
        return v44.Slot:CheckInputActive();
    else
        return true;
    end;
end;
v0.SetFreezeHoverGrow = function(v45, v46) --[[ Line: 277 ]] --[[ Name: SetFreezeHoverGrow ]]
    v45.FreezeHoverGrow = v46;
end;
v0.HoverGrow = function(v47) --[[ Line: 281 ]] --[[ Name: HoverGrow ]]
    (v47.StageGrow or v47.Image):TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true);
end;
v0.HoverShrink = function(v48) --[[ Line: 292 ]] --[[ Name: HoverShrink ]]
    (v48.StageGrow or v48.Image):TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true);
end;
v0.GrowOnHover = function(v49, v50) --[[ Line: 304 ]] --[[ Name: GrowOnHover ]]
    local v51 = v49.GrowOnHoverListeners ~= nil;
    if v50 == v51 then
        return;
    elseif v51 then
        for _, v53 in ipairs(v49.GrowOnHoverListeners) do
            v53:Disconnect();
        end;
        v49.GrowOnHoverListners = nil;
        return;
    else
        local v54 = {};
        v49.GrowOnHoverListeners = v54;
        table.insert(v54, v49.StageGrow.MouseEnter:Connect(function(_, _) --[[ Line: 321 ]]
            -- upvalues: v49 (copy)
            if not v49:CheckInputActive() then
                return;
            elseif v49.FreezeHoverGrow then
                return;
            else
                v49:HoverGrow();
                return;
            end;
        end));
        table.insert(v54, v49.StageGrow.MouseLeave:Connect(function(_, _) --[[ Line: 327 ]]
            -- upvalues: v49 (copy)
            if v49.FreezeHoverGrow then
                return;
            else
                v49:HoverShrink();
                return;
            end;
        end));
        return;
    end;
end;
v0.SetMouseoverText = function(v59, v60) --[[ Line: 336 ]] --[[ Name: SetMouseoverText ]]
    v59.MouseoverBoxConnections = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v59.Obj, v60);
end;
v0.IsInWorkspace = function(_) --[[ Line: 345 ]] --[[ Name: IsInWorkspace ]]
    return true;
end;
v0.Pop = function(v62, v63, v64) --[[ Line: 351 ]] --[[ Name: Pop ]]
    if not v62:IsInWorkspace() then
        return;
    else
        if v63 then
            if type(v63) == "number" then
                v63 = UDim2.new(v63, 0, v63, 0);
            end;
        else
            v63 = UDim2.new(0.7, 0, 0.7, 0);
        end;
        local v65 = v62.StagePop or v62.Image;
        v65.Size = v63;
        v65:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, v64 or 0.7, true);
        return;
    end;
end;
v0.SetFlippedPercent = function(v66, v67) --[[ Line: 375 ]] --[[ Name: SetFlippedPercent ]]
    if v66.Simple then
        return;
    elseif v67 == v66.LastFlippedPercent then
        return;
    else
        v66.LastFlippedPercent = v67;
        local v68 = math.abs(v67 - 0.5) * 2;
        if not v66.StageFlip then
            local _ = v66.Image;
        end;
        local _ = UDim2.new(v68, 0, 1, 0);
        local v71 = v67 >= 0.5;
        if v71 ~= v66.FlipHidden then
            v66.FlipHidden = v71;
            if v71 then
                v66.Content.Visible = false;
                v66.Border.Visible = false;
                v66.Card.ImageColor3 = v66.BGColorClosed;
                return;
            else
                v66.Content.Visible = true;
                v66.Border.Visible = true;
                v66.Card.ImageColor3 = v66.BGColorOpen;
            end;
        end;
        return;
    end;
end;
v0.SetColor = function(v72, v73) --[[ Line: 423 ]] --[[ Name: SetColor ]]
    if v72.Simple then
        return;
    else
        v72.Color = v73;
        v72.BGColorOpen = v72.Color:lerp(Color3.fromRGB(0, 0, 0), 0.1);
        v72.BGColorClosed = v72.Color;
        v72.Border.ImageColor3 = v72.Color;
        if v72.Flipped then
            v72.Card.ImageColor3 = v72.BGColorClosed;
            return;
        else
            v72.Card.ImageColor3 = v72.BGColorOpen;
            return;
        end;
    end;
end;
v0.SetPosition = function(v74, v75) --[[ Line: 442 ]] --[[ Name: SetPosition ]]
    v74.Obj.Position = v75;
end;
v0.GetObj = function(v76) --[[ Line: 448 ]] --[[ Name: GetObj ]]
    return v76.Obj;
end;
v0.GetSlot = function(v77) --[[ Line: 453 ]] --[[ Name: GetSlot ]]
    return v77.Slot;
end;
v0.SetSlot = function(v78, v79) --[[ Line: 458 ]] --[[ Name: SetSlot ]]
    v78.Slot = v79;
end;
v0.AddContent = function(v80, v81) --[[ Line: 462 ]] --[[ Name: AddContent ]]
    v81.Parent = v80.Content;
end;
v0.CancelFlipTween = function(v82) --[[ Line: 469 ]] --[[ Name: CancelFlipTween ]]
    if not v82.FlipTween then
        return;
    else
        v82.FlipTween:Pause();
        v82.FlipTween = nil;
        return;
    end;
end;
v0.StartFlipTween = function(v83, v84, v85) --[[ Line: 475 ]] --[[ Name: StartFlipTween ]]
    -- upvalues: l_TweenService_0 (copy)
    if v83.Simple then
        return;
    else
        v83:CancelFlipTween();
        if v85 then
            v83.FlippedPercent.Value = v84;
            return;
        else
            local v86 = math.abs(v84 - 0.5) * 2 * 0.2;
            local v87 = TweenInfo.new(v86, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            local v88 = l_TweenService_0:Create(v83.FlippedPercent, v87, {
                Value = v84
            });
            v88.Completed:Connect(function(_) --[[ Line: 491 ]]
                -- upvalues: v83 (copy), v88 (copy)
                if v83.FlipTween == v88 then
                    v83.FlipTween = nil;
                end;
            end);
            v83.FlipTween = v88;
            v88:Play();
            return;
        end;
    end;
end;
v0.FlipUp = function(v90, v91) --[[ Line: 500 ]] --[[ Name: FlipUp ]]
    if not v90.Flipped then
        return;
    else
        v90.Flipped = false;
        v90:StartFlipTween(0, v91);
        return;
    end;
end;
v0.FlipDown = function(v92, v93) --[[ Line: 506 ]] --[[ Name: FlipDown ]]
    if v92.Flipped then
        return;
    else
        v92.Flipped = true;
        v92:StartFlipTween(1, v93);
        return;
    end;
end;
v0.Flip = function(v94) --[[ Line: 514 ]] --[[ Name: Flip ]]
    local v95 = nil;
    if v94.Flipped then
        v94.Flipped = false;
        v95 = 0;
    else
        v94.Flipped = true;
        v95 = 1;
    end;
    v94:StartFlipTween(v95);
end;
v0.DoOnDestroy = function(v96, v97) --[[ Line: 529 ]] --[[ Name: DoOnDestroy ]]
    if not v96.OnDestroys then
        v96.OnDestroys = {
            v97
        };
        return;
    else
        table.insert(v96.OnDestroys, v97);
        return;
    end;
end;
v0.Destroy = function(v98, v99) --[[ Line: 543 ]] --[[ Name: Destroy ]]
    if not v98.Alive then
        return;
    else
        if not v99 and v98.Slot then
            v98.Slot:RemoveTile(true);
        end;
        if v98.OnDestroys then
            for _, v101 in pairs(v98.OnDestroys) do
                v101();
            end;
        end;
        v98.Obj:Destroy();
        if v98.FlippedPercent then
            v98.FlippedPercent:Destroy();
        end;
        v98.Alive = false;
        return;
    end;
end;
v0.DoOnPress = function(v102, v103) --[[ Line: 567 ]] --[[ Name: DoOnPress ]]
    if v102.OnPresses then
        table.insert(v102.OnPresses, v103);
        return;
    else
        v102.OnPresses = {
            v103
        };
        if not v102.Button then
            v102.Button = script.ObjButton:Clone();
            v102.Button.Parent = v102.Obj;
        end;
        v102.Button.Visible = true;
        local v104 = false;
        v102.Button.MouseButton1Click:Connect(function() --[[ Line: 587 ]]
            -- upvalues: v102 (copy), v104 (ref)
            if not v102.Alive then
                return;
            elseif v104 then
                return;
            else
                v104 = true;
                for _, v106 in ipairs(v102.OnPresses) do
                    v106();
                end;
                wait(0.1);
                v104 = false;
                return;
            end;
        end);
        return;
    end;
end;
v0.ShowCheckMark = function(v107) --[[ Line: 603 ]] --[[ Name: ShowCheckMark ]]
    local v108 = script.CheckMark:Clone();
    v108.Parent = v107.Overlay;
    return v108;
end;
return v0;