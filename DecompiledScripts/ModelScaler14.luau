local v0 = {};
v0.__index = v0;
v0.New = function(v1, v2) --[[ Line: 7 ]] --[[ Name: New ]]
    -- upvalues: v0 (copy)
    local v3 = setmetatable({}, v0);
    v3.Model = v1;
    if v2 then
        v3.AnchorCFrame = v2;
    else
        v3.AnchorCFrame = v0._GetDefaultAnchor(v3);
    end;
    local v4, v5 = v0._CaptureState(v3);
    v3.PartCache = v4;
    v3.AttachmentCache = v5;
    return v3;
end;
v0.Transform = function(v6, v7, v8) --[[ Line: 27 ]] --[[ Name: Transform ]]
    if not v6.Model.Parent then
        return;
    else
        local v9 = v8 or v6.AnchorCFrame;
        for v10, v11 in pairs(v6.PartCache) do
            v10.Size = v11.OriginalSize * v7;
            local v12 = v11.RelativeCF.Position * v7;
            local l_Rotation_0 = v11.RelativeCF.Rotation;
            v10.CFrame = v9 * CFrame.new(v12) * l_Rotation_0;
        end;
        for v14, v15 in pairs(v6.AttachmentCache) do
            v14.Position = v15.OriginalPosition * v7;
        end;
        return;
    end;
end;
v0._CaptureState = function(v16) --[[ Line: 49 ]] --[[ Name: _CaptureState ]]
    local v17 = {};
    local v18 = {};
    local v19 = v16.AnchorCFrame:Inverse();
    for _, v21 in pairs(v16.Model:GetDescendants()) do
        if v21:IsA("BasePart") then
            v17[v21] = {
                OriginalSize = v21.Size, 
                RelativeCF = v19 * v21.CFrame
            };
        elseif v21:IsA("Attachment") then
            v18[v21] = {
                OriginalPosition = v21.Position
            };
        end;
    end;
    return v17, v18;
end;
v0._GetDefaultAnchor = function(v22) --[[ Line: 72 ]] --[[ Name: _GetDefaultAnchor ]]
    local l_PrimaryPart_0 = v22.Model.PrimaryPart;
    if not l_PrimaryPart_0 then
        return v22.Model:GetPivot();
    else
        return l_PrimaryPart_0.CFrame * CFrame.new(0, -l_PrimaryPart_0.Size.Y / 2, 0);
    end;
end;
return v0;