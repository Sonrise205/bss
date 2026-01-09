local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local l_Size_0 = l_Parent_0.Size;
    local v2 = l_Size_0:Lerp(UDim2.new(l_Size_0.X.Scale, l_Size_0.X.Offset, 0, 0), 0.25);
    local v3 = nil;
    v3 = function() --[[ Line: 12 ]]
        -- upvalues: l_Parent_0 (copy), v2 (ref), l_Size_0 (copy), v3 (ref)
        if not l_Parent_0 or not l_Parent_0.Parent then
            return;
        else
            wait(0 + math.random() * 1.5);
            if not l_Parent_0 or not l_Parent_0.Parent then
                return;
            else
                v2 = l_Size_0:Lerp(UDim2.new(l_Size_0.X.Scale, l_Size_0.X.Offset, 0, 0), 0.1 + math.random() * 0.1);
                l_Parent_0.Size = v2;
                local v4 = 1 + math.random();
                l_Parent_0:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, v4, true, v3);
                return;
            end;
        end;
    end;
    v3();
    return;
end;