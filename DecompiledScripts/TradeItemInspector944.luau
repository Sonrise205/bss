local v0 = {};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 5 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    if not v1 then
        v1 = script.ItemInspector:Clone();
    end;
    local v2 = {
        Obj = v1, 
        Tradable = nil, 
        Tile = nil
    };
    setmetatable(v2, v0);
    return v2;
end;
v0.SetTile = function(v3, v4) --[[ Line: 24 ]] --[[ Name: SetTile ]]
    if not v4.Tradable then
        print("no tradable for tile");
        return false;
    elseif v3.Tile == v4 then
        print("already set to tile");
        return true;
    else
        v3.Tile = v4;
        v3:SetTradable(v4.Tradable);
        return;
    end;
end;
v0.SetTradable = function(v5, v6) --[[ Line: 44 ]] --[[ Name: SetTradable ]]
    v5.Tradable = v6;
    local l_v6_InspectorGui_0, v8 = v6:GetInspectorGui();
    if not l_v6_InspectorGui_0 then
        v5:Clear();
        return;
    else
        v5.Obj.TitleBar.TitleLabel.Text = v8;
        v5.Obj.TitleBar.TitleShadow.Text = v8;
        local l_Content_0 = v5.Obj.Content;
        for _, v11 in ipairs(l_Content_0:GetChildren()) do
            v11:Destroy();
        end;
        l_v6_InspectorGui_0.Parent = l_Content_0;
        local v12 = l_Content_0.AbsoluteSize.X * 0.95 / l_v6_InspectorGui_0.AbsoluteSize.X;
        local l_UIScale_0 = Instance.new("UIScale");
        l_UIScale_0.Scale = v12;
        l_UIScale_0.Parent = l_v6_InspectorGui_0;
        print("uiScale", v12);
        l_v6_InspectorGui_0.Position = UDim2.new(0, 0, 0, 0);
        l_Content_0.CanvasPosition = Vector2.new(0, 0);
        return;
    end;
end;
v0.Clear = function(v14) --[[ Line: 169 ]] --[[ Name: Clear ]]
    v14.Obj.TitleBar.TitleLabel.Text = "";
    v14.Obj.TitleBar.TitleShadow.Text = "";
    local l_Content_1 = v14.Obj.Content;
    for _, v17 in ipairs(l_Content_1:GetChildren()) do
        v17:Destroy();
    end;
end;
v0.Show = function(_) --[[ Line: 180 ]] --[[ Name: Show ]]

end;
v0.Hide = function(_) --[[ Line: 185 ]] --[[ Name: Hide ]]

end;
return v0;