local v8 = {
    SizeScaleToOffset = function(v0) --[[ Line: 5 ]] --[[ Name: SizeScaleToOffset ]]
        local l_Parent_0 = v0.Parent;
        if not l_Parent_0 then
            warn("Cannot convert scale to offset without parent");
            return;
        else
            local l_AbsoluteSize_0 = l_Parent_0.AbsoluteSize;
            local v3 = l_AbsoluteSize_0 * (v0.AbsoluteSize / l_AbsoluteSize_0);
            v0.Size = UDim2.new(0, v3.X, 0, v3.Y);
            return;
        end;
    end, 
    PositionScaleToOffset = function(v4) --[[ Line: 63 ]] --[[ Name: PositionScaleToOffset ]]
        local l_Parent_1 = v4.Parent;
        if not l_Parent_1 then
            warn("Cannot convert scale to offset without parent");
            return;
        else
            local l_AbsolutePosition_0 = l_Parent_1.AbsolutePosition;
            local v7 = v4.AbsolutePosition - l_AbsolutePosition_0;
            v4.Position = UDim2.new(0, v7.X, 0, v7.Y);
            return;
        end;
    end
};
v8.ScaleToOffset = function(v9) --[[ Line: 82 ]] --[[ Name: ScaleToOffset ]]
    -- upvalues: v8 (copy)
    if not v9 or not v9:IsA("GuiObject") then
        return;
    else
        v8.SizeScaleToOffset(v9);
        v8.PositionScaleToOffset(v9);
        return;
    end;
end;
v8.ChildrenScaleToOffset = function(v10) --[[ Line: 88 ]] --[[ Name: ChildrenScaleToOffset ]]
    -- upvalues: v8 (copy)
    for _, v12 in ipairs(v10:GetChildren()) do
        v8.ChildrenScaleToOffset(v12);
        v8.ScaleToOffset(v12);
    end;
end;
return v8;