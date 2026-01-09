local l_Parent_0 = script.Parent;
l_Parent_0.ScrollingDirection = Enum.ScrollingDirection.Y;
l_Parent_0.Changed:Connect(function(v1) --[[ Line: 5 ]]
    -- upvalues: l_Parent_0 (copy)
    if v1 ~= "CanvasPosition" then
        return;
    else
        l_Parent_0.CanvasPosition = Vector2.new(0, l_Parent_0.CanvasPosition.Y);
        return;
    end;
end);