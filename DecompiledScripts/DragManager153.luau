local v0 = {};
v0.__index = v0;
local l_TweenService_0 = game:GetService("TweenService");
v0.new = function(v2, v3) --[[ Line: 6 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    if not v3 then
        v3 = {};
    end;
    local v4 = {
        Obj = v2, 
        GrabAnchorPoint = v3.GrabAnchorPoint or Vector2.new(0.5, 0.5), 
        OnStarts = {}, 
        OnUpdates = {}, 
        OnEnds = {}, 
        OnClicks = {}, 
        OnPresses = {}, 
        Menu = v3.Menu, 
        AnimateReturnToPin = v3.AnimateReturnToPin or true, 
        ScalableLayer = v3.ScalableLayer or nil, 
        Connections = {}, 
        DragStartDist = v3.DragStartDist, 
        HasInput = nil, 
        Dragging = nil, 
        Pulling = nil, 
        ActiveAnimCount = 0
    };
    if not v3.OnStarts then
        v3.OnStarts = {};
    end;
    if not v3.OnEnds then
        v3.OnEnds = {};
    end;
    if not v3.OnUpdates then
        v3.OnUpdates = {};
    end;
    if not v3.OnClicks then
        v3.OnClicks = {};
    end;
    if not v3.OnPresses then
        v3.OnPresses = {};
    end;
    if v3.OnStart then
        table.insert(v4.OnStarts, v3.OnStart);
    end;
    if v3.OnUpdate then
        table.insert(v4.OnUpdates, v3.OnUpdate);
    end;
    if v3.OnEnd then
        table.insert(v4.OnEnds, v3.OnEnd);
    end;
    if v3.OnClick then
        table.insert(v4.OnClicks, v3.OnClick);
    end;
    if v3.OnPress then
        table.insert(v4.OnPresses, v3.OnPress);
    end;
    setmetatable(v4, v0);
    v4:SetPin();
    local v6 = v2.InputBegan:Connect(function(v5) --[[ Line: 86 ]]
        -- upvalues: v4 (copy)
        if not v4.Obj then
            return;
        elseif v4.Menu and v4.Menu():ChildIsOpen() then
            return;
        else
            v4:OnInputBegin(v5);
            return;
        end;
    end);
    v4.Connections[v6] = v6;
    v4.Connections[v6] = v6;
    local v7 = v2.Destroying:Connect(function() --[[ Line: 122 ]]
        -- upvalues: v4 (copy)
        v4:Destroy();
    end);
    v4.Connections[v7] = v7;
    return v4;
end;
local function _(v8) --[[ Line: 134 ]] --[[ Name: _validateInputIsGamepad ]]
    local v9 = false;
    if v8.Value >= Enum.UserInputType.Gamepad1.Value then
        v9 = v8.Value <= Enum.UserInputType.Gamepad8.Value;
    end;
    return v9;
end;
local function v16(v11, v12) --[[ Line: 140 ]] --[[ Name: _resolveContinuityPosition ]]
    local l_UserInputType_0 = v11.UserInputType;
    local l_UserInputType_1 = v12.UserInputType;
    if l_UserInputType_0 == l_UserInputType_1 then
        return v12.Position;
    else
        if l_UserInputType_0 == Enum.UserInputType.MouseButton1 then
            if l_UserInputType_1 == Enum.UserInputType.MouseMovement then
                return v12.Position;
            else
                local v15 = false;
                if l_UserInputType_1.Value >= Enum.UserInputType.Gamepad1.Value then
                    v15 = l_UserInputType_1.Value <= Enum.UserInputType.Gamepad8.Value;
                end;
                if v15 and v12.KeyCode == Enum.KeyCode.Thumbstick1 then
                    return (game:GetService("UserInputService"):GetMouseLocation());
                end;
            end;
        end;
        return nil;
    end;
end;
v0.Destroy = function(v17) --[[ Line: 175 ]] --[[ Name: Destroy ]]
    for v18, _ in pairs(v17.Connections) do
        v18:Disconnect();
    end;
    v17.Connections = nil;
    v17.Obj = nil;
end;
v0.OnInputBegin = function(v20, v21) --[[ Line: 184 ]] --[[ Name: OnInputBegin ]]
    -- upvalues: v16 (copy)
    if v20.Pulling then
        return;
    elseif v20.ActiveAnimCount > 0 then
        return;
    elseif v20.Pulling or v20.Dragging then
        return;
    elseif v21.UserInputType ~= Enum.UserInputType.MouseButton1 and v21.UserInputType ~= Enum.UserInputType.Touch then
        return;
    elseif v21.UserInputState ~= Enum.UserInputState.Begin then
        return;
    else
        v20.Pulling = true;
        task.spawn(function() --[[ Line: 202 ]]
            -- upvalues: v21 (copy), v20 (copy)
            local v22 = Vector2.new(math.floor(v21.Position.X), (math.floor(v21.Position.Y)));
            while v20.Pulling or v20.Dragging do
                local v23 = math.floor(v21.Position.X);
                local v24 = math.floor(v21.Position.Y);
                if v23 ~= v22.X or v24 ~= v22.Y then
                    local v25 = v23 - v22.X;
                    local v26 = v24 - v22.Y;
                    print("drag pos moved to (", v23, ",", v24, ") (delta: ", v25, ",", v26, ")");
                    v22 = Vector2.new(v23, v24);
                end;
                wait();
            end;
        end);
        if v20.OnPresses then
            for _, v28 in pairs(v20.OnPresses) do
                v28(v21.Position);
            end;
        end;
        local l_Position_0 = v21.Position;
        local v30 = time();
        if v21.UserInputType == Enum.UserInputType.Touch then
            v20.ScrollingFrame = v20.Obj:FindFirstAncestorOfClass("ScrollingFrame");
            if v20.ScrollingFrame then
                v20.OriginalScrollingEnabled = v20.ScrollingFrame.ScrollingEnabled;
                v20.ScrollingFrame.ScrollingEnabled = false;
            end;
        end;
        if v20.ScaleTween then
            v20.ScaleTween:Pause();
            v20.ScaleTween = nil;
        end;
        local l_ScalableLayer_0 = v20.ScalableLayer;
        if l_ScalableLayer_0 then
            l_ScalableLayer_0.Size = UDim2.new(0.9, 0, 0.9, 0);
        end;
        local v32 = {};
        local v33 = nil;
        local function v37(v34) --[[ Line: 262 ]] --[[ Name: endPulling ]]
            -- upvalues: v20 (copy), v32 (copy), v33 (ref)
            if not v34 and v20.ScrollingFrame then
                v20.ScrollingFrame.ScrollingEnabled = v20.OriginalScrollingEnabled;
                v20.OriginalScrollingEnabled = nil;
                v20.ScrollingFrame = nil;
            end;
            v20:AnimScaleLayerReturn();
            for _, v36 in ipairs(v32) do
                v36:Disconnect();
            end;
            v20.Pulling = nil;
            if v20.InputPositionUpdater == v33 then
                v20.InputPositionUpdater = nil;
            end;
        end;
        local v38 = v20.DragStartDist or (v20.PinAbsSize.X + v20.PinAbsSize.Y) / 2 * 0.33;
        local v39 = Vector2.new(math.floor(v21.Position.X), (math.floor(v21.Position.Y)));
        v33 = function(v40) --[[ Line: 295 ]]
            -- upvalues: v39 (copy), v39 (copy), l_ScalableLayer_0 (copy), v38 (ref), v20 (copy), v21 (copy), v37 (copy)
            local v41 = Vector2.new(math.floor(v40.X), (math.floor(v40.Y)));
            if v41.X == v39.X and v41.Y == v39.Y then
                return;
            else
                local l_Magnitude_0 = (v41 - v39).Magnitude;
                if l_ScalableLayer_0 then
                    local v43 = 0.5 + 0.4 * (1 - math.clamp(l_Magnitude_0 / v38, 0, 1));
                    l_ScalableLayer_0.Size = UDim2.new(v43, 0, v43, 0);
                end;
                if v38 <= l_Magnitude_0 then
                    v20:DragBegin(v21);
                    v37(true);
                    return;
                else
                    return;
                end;
            end;
        end;
        v20.InputPositionUpdater = v33;
        local v47 = v21.Changed:Connect(function(_) --[[ Line: 323 ]]
            -- upvalues: v20 (copy), v21 (copy), v33 (ref), v37 (copy), v30 (copy), l_Position_0 (copy)
            if not v20.Obj then
                return;
            elseif not v20.Pulling then
                return;
            elseif v21.UserInputState == Enum.UserInputState.Change then
                v33(v21.Position);
                return;
            else
                if v21.UserInputState == Enum.UserInputState.End then
                    v37();
                    if time() - v30 < 0.3 and (v21.Position - l_Position_0).Magnitude < 10 then
                        for _, v46 in pairs(v20.OnClicks) do
                            v46(v21.Position);
                        end;
                        return;
                    end;
                end;
                return;
            end;
        end);
        v20.Connections[v47] = v47;
        table.insert(v32, v47);
        local v50 = game:GetService("UserInputService").InputChanged:Connect(function(v48) --[[ Line: 363 ]]
            -- upvalues: v20 (copy), v16 (ref), v21 (copy), v33 (ref)
            if not v20.Obj then
                return;
            elseif not v20.Pulling then
                return;
            else
                local v49 = v16(v21, v48);
                if v49 then
                    v33(v49);
                end;
                return;
            end;
        end);
        table.insert(v32, v50);
        v20.Connections[v50] = v50;
        return;
    end;
end;
v0.AnimScaleLayerReturn = function(v51) --[[ Line: 387 ]] --[[ Name: AnimScaleLayerReturn ]]
    -- upvalues: l_TweenService_0 (copy)
    if not v51.ScalableLayer then
        return;
    else
        local v52 = TweenInfo.new(0.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
        local v53 = {
            Size = UDim2.new(1, 0, 1, 0)
        };
        if v51.ScaleTween then
            v51.ScaleTween:Pause();
            v51.ScaleTween = nil;
        end;
        v51.ScaleTween = l_TweenService_0:Create(v51.ScalableLayer, v52, v53);
        v51.ScaleTween:Play();
        return;
    end;
end;
v0.DragBegin = function(v54, v55) --[[ Line: 414 ]] --[[ Name: DragBegin ]]
    -- upvalues: v16 (copy)
    if v54.Dragging then
        return;
    else
        v54:MoveToScreen(v55.Position);
        for _, v57 in ipairs(v54.OnStarts) do
            v57(v55.Position);
        end;
        v54.Dragging = true;
        local v58 = {};
        v54.InstanceConnection = v58;
        local l_Position_1 = v54.Obj.Position;
        local v60 = Vector2.new(math.floor(v55.Position.X), (math.floor(v55.Position.Y)));
        local function v68(v61) --[[ Line: 437 ]] --[[ Name: updateDrag ]]
            -- upvalues: v60 (copy), v60 (copy), l_Position_1 (copy), v54 (copy)
            local v62 = Vector2.new(math.floor(v61.X), (math.floor(v61.Y)));
            if v62.X == v60.X and v62.Y == v60.Y then
                return;
            else
                local v63 = v62 - v60;
                local v64 = nil;
                local v65 = nil;
                v64 = l_Position_1.X.Offset + v63.X;
                v65 = l_Position_1.Y.Offset + v63.Y;
                v54.Obj.Position = UDim2.new(0, v64, 0, v65);
                for _, v67 in ipairs(v54.OnUpdates) do
                    v67(v62);
                end;
                return;
            end;
        end;
        v54.InputPositionUpdater = v68;
        local v74 = v55.Changed:Connect(function(_) --[[ Line: 458 ]]
            -- upvalues: v54 (copy), v55 (copy), v68 (copy), v58 (copy)
            if not v54.Obj then
                return;
            elseif not v54.Dragging then
                return;
            elseif v55.UserInputState == Enum.UserInputState.Change then
                v68(v55.Position);
                return;
            else
                if v55.UserInputState == Enum.UserInputState.End then
                    if v54.InputPositionUpdater == v68 then
                        v54.InputPositionUpdater = nil;
                    end;
                    if v54.ScrollingFrame then
                        v54.ScrollingFrame.ScrollingEnabled = v54.OriginalScrollingEnabled;
                        v54.OriginalScrollingEnabled = nil;
                        v54.ScrollingFrame = nil;
                    end;
                    for _, v71 in ipairs(v54.OnEnds) do
                        v71(v55.Position);
                    end;
                    if v54.Obj then
                        v54:ReturnToPin();
                        for _, v73 in ipairs(v58) do
                            v54.Connections[v73] = nil;
                            v73:Disconnect();
                        end;
                    end;
                end;
                return;
            end;
        end);
        v54.Connections[v74] = v74;
        table.insert(v58, v74);
        local v77 = game:GetService("UserInputService").InputChanged:Connect(function(v75) --[[ Line: 503 ]]
            -- upvalues: v54 (copy), v16 (ref), v55 (copy), v68 (copy)
            if not v54.Obj then
                return;
            elseif not v54.Dragging then
                return;
            else
                local v76 = v16(v55, v75);
                if v76 then
                    v68(v76);
                end;
                return;
            end;
        end);
        table.insert(v58, v77);
        v54.Connections[v77] = v77;
        return;
    end;
end;
v0.SetPin = function(v78, v79) --[[ Line: 525 ]] --[[ Name: SetPin ]]
    local l_Obj_0 = v78.Obj;
    v78.PinParent = v79 or l_Obj_0.Parent;
    v78.PinLocalPos = l_Obj_0.Position;
    v78.PinLocalSize = l_Obj_0.Size;
    v78.PinAbsSize = l_Obj_0.AbsoluteSize;
    v78.PinAbsPos = l_Obj_0.AbsolutePosition;
    v78.PinAbsPosOffset = v78.PinAbsPos - v78.PinParent.AbsolutePosition;
end;
v0.ChangePinParent = function(v81, v82) --[[ Line: 536 ]] --[[ Name: ChangePinParent ]]
    local _ = v81.Obj;
    v81.PinParent = v82;
end;
v0.ReturnToPin = function(v84) --[[ Line: 544 ]] --[[ Name: ReturnToPin ]]
    -- upvalues: l_TweenService_0 (copy)
    if not v84.Obj then
        return;
    elseif v84.ActiveAnimCount > 0 then
        return;
    else
        local l_Obj_2 = v84.Obj;
        if not l_Obj_2.Parent then
            return;
        elseif not v84.AnimateReturnToPin then
            l_Obj_2.Parent = v84.PinParent;
            l_Obj_2.Position = v84.PinLocalPos;
            l_Obj_2.Size = v84.PinLocalSize;
            v84.Dragging = nil;
            return;
        else
            local v86 = TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
            local v87 = v84.PinParent.AbsolutePosition + v84.PinAbsPosOffset;
            local l_AbsolutePosition_0 = l_Obj_2.Parent.AbsolutePosition;
            local v89 = v87.X - l_AbsolutePosition_0.X;
            local v90 = v87.Y - l_AbsolutePosition_0.Y;
            local v91 = {
                Position = UDim2.new(0, v89, 0, v90), 
                Size = UDim2.new(0, v84.PinAbsSize.X, 0, v84.PinAbsSize.Y)
            };
            local v92 = l_TweenService_0:Create(l_Obj_2, v86, v91);
            v92:Play();
            v92.Completed:Connect(function(_) --[[ Line: 595 ]]
                -- upvalues: l_Obj_2 (copy), v84 (copy)
                if not l_Obj_2 or not l_Obj_2.Parent then
                    return;
                else
                    l_Obj_2.Parent = v84.PinParent;
                    l_Obj_2.Size = v84.PinLocalSize;
                    l_Obj_2.Position = v84.PinLocalPos;
                    v84.Dragging = nil;
                    if v84.DoPostReturnToPinOnce then
                        v84.DoPostReturnToPinOnce();
                        v84.DoPostReturnToPinOnce = nil;
                    end;
                    return;
                end;
            end);
            return;
        end;
    end;
end;
v0.MoveToScreen = function(v94, v95) --[[ Line: 613 ]] --[[ Name: MoveToScreen ]]
    local l_Obj_3 = v94.Obj;
    local _ = l_Obj_3.AnchorPoint;
    local v98 = require(game.ReplicatedStorage.Menus).GetCursorLayer();
    local l_AbsolutePosition_1 = v98.AbsolutePosition;
    local v100 = nil;
    if v94.GrabAnchorPoint then
        v100 = Vector2.new(v95.X, v95.Y) - l_AbsolutePosition_1;
        local l_AnchorPoint_1 = l_Obj_3.AnchorPoint;
        local v102 = v94.PinAbsSize.X * (v94.GrabAnchorPoint.X - l_AnchorPoint_1.X);
        local v103 = v94.PinAbsSize.Y * (v94.GrabAnchorPoint.Y - l_AnchorPoint_1.Y);
        v100 = v100 - Vector2.new(v102, v103);
    else
        v100 = l_Obj_3.AbsolutePosition - l_AbsolutePosition_1;
    end;
    l_Obj_3.Size = UDim2.new(0, v94.PinAbsSize.X, 0, v94.PinAbsSize.Y);
    l_Obj_3.Parent = v98;
    l_Obj_3.Position = UDim2.new(0, v100.X, 0, v100.Y);
end;
v0.TweenToPin = function(v104, v105, v106) --[[ Line: 641 ]] --[[ Name: TweenToPin ]]
    -- upvalues: l_TweenService_0 (copy)
    v104.ActiveAnimCount = v104.ActiveAnimCount + 1;
    if v105 then
        v104.PinParent = v105;
    else
        v105 = v104.PinParent;
    end;
    local l_Obj_4 = v104.Obj;
    local _ = l_Obj_4.AnchorPoint;
    if not v106 then
        local v109 = require(game.ReplicatedStorage.Menus).GetCursorLayer();
        local l_AbsolutePosition_2 = v109.AbsolutePosition;
        local v111 = l_Obj_4.AbsolutePosition - l_AbsolutePosition_2;
        l_Obj_4.Size = UDim2.new(0, v104.PinAbsSize.X, 0, v104.PinAbsSize.Y);
        l_Obj_4.Parent = v109;
        l_Obj_4.Position = UDim2.new(0, v111.X, 0, v111.Y);
    end;
    local v112 = v105.AbsolutePosition + v104.PinAbsPosOffset;
    local v113 = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
    local v114 = {
        Position = UDim2.new(0, v112.X, 0, v112.Y)
    };
    local v115 = l_TweenService_0:Create(l_Obj_4, v113, v114);
    v115:Play();
    v115.Completed:Connect(function(_) --[[ Line: 688 ]]
        -- upvalues: v104 (copy), v106 (copy), l_Obj_4 (copy)
        local l_v104_0 = v104;
        l_v104_0.ActiveAnimCount = l_v104_0.ActiveAnimCount - 1;
        if not v106 then
            l_Obj_4.Parent = v104.PinParent;
        end;
        l_Obj_4.Size = v104.PinLocalSize;
        l_Obj_4.Position = v104.PinLocalPos;
        v104.Dragging = nil;
    end);
end;
v0.Interrupt = function(_) --[[ Line: 701 ]] --[[ Name: Interrupt ]]

end;
return v0;