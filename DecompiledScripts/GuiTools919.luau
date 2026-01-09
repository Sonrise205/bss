local v0 = {};
local _ = UDim2.new(0, 0, 0, 32);
local v2 = UDim2.new(0, 256, 0, 384);
local v3 = UDim2.new(0, 256, 0, 64);
local v4 = UDim2.new(0, 384, 0, 256);
v0.GetMenuSize = function(_) --[[ Line: 12 ]] --[[ Name: GetMenuSize ]]
    -- upvalues: v2 (copy)
    return v2 + UDim2.new(0, 0, 0, 0);
end;
local v6 = {};
local function _(v7) --[[ Line: 22 ]] --[[ Name: newGuiElem ]]
    local v8 = Instance.new(v7);
    v8.BorderSizePixel = 2;
    return v8;
end;
local function _(v10, v11) --[[ Line: 28 ]] --[[ Name: eSetColor ]]
    v10.BackgroundColor3 = v11;
    v10.BorderColor3 = v11:lerp(Color3.new(0, 0, 0), 0.2);
end;
local function _(v13) --[[ Line: 33 ]] --[[ Name: eGuiParent ]]
    local l_Parent_0 = v13.Parent;
    while true do
        if l_Parent_0 ~= nil then
            if l_Parent_0:IsA("GuiObject") then
                return l_Parent_0;
            else
                l_Parent_0 = l_Parent_0.Parent;
            end;
        else
            return nil;
        end;
    end;
end;
local _ = function(v16, v17, v18) --[[ Line: 49 ]] --[[ Name: ePointToOffsets ]]
    local _ = v16.Size;
    local v20 = v16.Size.X.Offset * v17;
    local v21 = v16.Size.Y.Offset * v18;
    return UDim2.new(0, v20, 0, v21);
end;
local _ = function(v23, v24, v25, v26, v27) --[[ Line: 57 ]] --[[ Name: ePointToPos ]]
    local l_Parent_1 = v23.Parent;
    local v29;
    while true do
        if l_Parent_1 ~= nil then
            if l_Parent_1:IsA("GuiObject") then
                v29 = l_Parent_1;
                break;
            else
                l_Parent_1 = l_Parent_1.Parent;
            end;
        else
            v29 = nil;
            break;
        end;
    end;
    if not v29 then
        return;
    else
        local _ = v23.Size;
        local v31 = v23.Size.X.Offset * v24;
        local v32 = v23.Size.Y.Offset * v25;
        l_Parent_1 = UDim2.new(0, v31, 0, v32);
        v31 = v29.Size;
        v32 = v29.Size.X.Offset * v26;
        local v33 = v29.Size.Y.Offset * v27;
        return UDim2.new(0, v32, 0, v33) - l_Parent_1;
    end;
end;
v0.ArrangeCenter = function(_, v36) --[[ Line: 68 ]] --[[ Name: ArrangeCenter ]]
    local l_Parent_2 = v36.Parent;
    local v38;
    while true do
        if l_Parent_2 ~= nil then
            if l_Parent_2:IsA("GuiObject") then
                v38 = l_Parent_2;
                break;
            else
                l_Parent_2 = l_Parent_2.Parent;
            end;
        else
            v38 = nil;
            break;
        end;
    end;
    local v39;
    if not v38 then
        v39 = nil;
    else
        local _ = v36.Size;
        local v41 = v36.Size.X.Offset * 0.5;
        local v42 = v36.Size.Y.Offset * 0.5;
        l_Parent_2 = UDim2.new(0, v41, 0, v42);
        v41 = v38.Size;
        v42 = v38.Size.X.Offset * 0.5;
        local v43 = v38.Size.Y.Offset * 0.5;
        v39 = UDim2.new(0, v42, 0, v43) - l_Parent_2;
    end;
    v36.Position = v39;
end;
v0.ArrangeCenterX = function(_, v45) --[[ Line: 73 ]] --[[ Name: ArrangeCenterX ]]
    local l_Parent_3 = v45.Parent;
    local v47;
    while true do
        if l_Parent_3 ~= nil then
            if l_Parent_3:IsA("GuiObject") then
                v47 = l_Parent_3;
                break;
            else
                l_Parent_3 = l_Parent_3.Parent;
            end;
        else
            v47 = nil;
            break;
        end;
    end;
    local v48;
    if not v47 then
        v48 = nil;
    else
        local _ = v45.Size;
        local v50 = v45.Size.X.Offset * 0.5;
        local v51 = v45.Size.Y.Offset * 0;
        l_Parent_3 = UDim2.new(0, v50, 0, v51);
        v50 = v47.Size;
        v51 = v47.Size.X.Offset * 0.5;
        local v52 = v47.Size.Y.Offset * 0;
        v48 = UDim2.new(0, v51, 0, v52) - l_Parent_3;
    end;
    v45.Position = UDim2.new(0, v48.X.Offset, 0, v45.Position.Y.Offset);
end;
v0.ArrangeCenterY = function(_, v54) --[[ Line: 78 ]] --[[ Name: ArrangeCenterY ]]
    local l_Parent_4 = v54.Parent;
    local v56;
    while true do
        if l_Parent_4 ~= nil then
            if l_Parent_4:IsA("GuiObject") then
                v56 = l_Parent_4;
                break;
            else
                l_Parent_4 = l_Parent_4.Parent;
            end;
        else
            v56 = nil;
            break;
        end;
    end;
    local v57;
    if not v56 then
        v57 = nil;
    else
        local _ = v54.Size;
        local v59 = v54.Size.X.Offset * 0.5;
        local v60 = v54.Size.Y.Offset * 0;
        l_Parent_4 = UDim2.new(0, v59, 0, v60);
        v59 = v56.Size;
        v60 = v56.Size.X.Offset * 0.5;
        local v61 = v56.Size.Y.Offset * 0;
        v57 = UDim2.new(0, v60, 0, v61) - l_Parent_4;
    end;
    v54.Position = UDim2.new(0, v54.Position.X.Offset, 0, v57.Y.Offset);
end;
v0.ArrangePoints = function(_, v63, v64, v65, v66, v67) --[[ Line: 84 ]] --[[ Name: ArrangePoints ]]
    local l_Parent_5 = v63.Parent;
    local v69;
    while true do
        if l_Parent_5 ~= nil then
            if l_Parent_5:IsA("GuiObject") then
                v69 = l_Parent_5;
                break;
            else
                l_Parent_5 = l_Parent_5.Parent;
            end;
        else
            v69 = nil;
            break;
        end;
    end;
    local v70;
    if not v69 then
        v70 = nil;
    else
        local _ = v63.Size;
        local v72 = v63.Size.X.Offset * v64;
        local v73 = v63.Size.Y.Offset * v65;
        l_Parent_5 = UDim2.new(0, v72, 0, v73);
        v72 = v69.Size;
        v73 = v69.Size.X.Offset * v66;
        local v74 = v69.Size.Y.Offset * v67;
        v70 = UDim2.new(0, v73, 0, v74) - l_Parent_5;
    end;
    v63.Position = v70;
end;
local function _(v75) --[[ Line: 94 ]] --[[ Name: menuMakeIsolatedSelfInvisible ]]
    v75.Bar.Visible = false;
    v75.Content.Visible = false;
end;
local function _(v77, v78) --[[ Line: 101 ]] --[[ Name: menuAddRow ]]
    -- upvalues: v3 (copy)
    local l_NumRows_0 = v77.NumRows;
    local l_Value_0 = l_NumRows_0.Value;
    local v81 = 8 + l_Value_0 * (8 + v3.Y.Offset);
    v78.Parent = v77.Content;
    v78.Position = UDim2.new(0, 0, 0, v81);
    l_NumRows_0.Value = l_Value_0 + 1;
end;
local function _(v83) --[[ Line: 116 ]] --[[ Name: menuAnimClose ]]
    v83:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
end;
local function _(v85) --[[ Line: 128 ]] --[[ Name: menuAnimOpen ]]
    v85:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0.25, true);
end;
local function v87(v88, v89) --[[ Line: 139 ]] --[[ Name: menuClose ]]
    -- upvalues: v87 (copy)
    v88.IsOpen.Value = false;
    if v89 then
        v88.Position = UDim2.new(-1, 0, 0, 0);
    else
        v88:TweenPosition(UDim2.new(-1, 0, 0, 0), "Out", "Quint", 0.15, true);
    end;
    local l_Children_0 = v88.ChildMenus:GetChildren();
    for _, v92 in pairs(l_Children_0) do
        v87(v92);
    end;
end;
local function v102(v93, v94) --[[ Line: 156 ]] --[[ Name: menuOpen ]]
    -- upvalues: v87 (copy), v6 (copy)
    v93.IsOpen.Value = true;
    if v94 then
        v93.Position = UDim2.new(0, 0, 0, 0);
    else
        v93:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0.25, true);
    end;
    local l_Parent_6 = v93.Parent;
    v93.Parent = nil;
    v93.Parent = l_Parent_6;
    if l_Parent_6 ~= nil and l_Parent_6.Name == "ChildMenus" then
        local l_l_Parent_6_Children_0 = l_Parent_6:GetChildren();
        for _, v98 in pairs(l_l_Parent_6_Children_0) do
            if v98.Name ~= v93.Name then
                v87(v98);
            end;
        end;
    end;
    local v99 = v6[v93.Name];
    if v99 ~= nil then
        for _, v101 in ipairs(v99) do
            v101();
        end;
    end;
end;
local function _(v103) --[[ Line: 192 ]] --[[ Name: menuToggle ]]
    -- upvalues: v87 (copy), v102 (copy)
    if v103.IsOpen.Value then
        v87(v103);
        return;
    else
        v102(v103);
        return;
    end;
end;
local function v118(v105, v106) --[[ Line: 206 ]] --[[ Name: makeMenu ]]
    -- upvalues: v2 (copy), v3 (copy), v87 (copy), v102 (copy)
    local l_ImageButton_0 = Instance.new("ImageButton");
    l_ImageButton_0.Name = v105;
    l_ImageButton_0.Size = v2;
    l_ImageButton_0.BackgroundTransparency = 1;
    local l_IntValue_0 = Instance.new("IntValue");
    l_IntValue_0.Name = "NumRows";
    l_IntValue_0.Value = 0;
    l_IntValue_0.Parent = l_ImageButton_0;
    local l_Folder_0 = Instance.new("Folder");
    l_Folder_0.Name = "ChildMenus";
    local l_Folder_1 = Instance.new("Folder");
    l_Folder_1.Name = "ChildTabs";
    local l_BoolValue_0 = Instance.new("BoolValue");
    l_BoolValue_0.Name = "IsOpen";
    l_BoolValue_0.Value = true;
    l_BoolValue_0.Parent = l_ImageButton_0;
    local l_BoolValue_1 = Instance.new("BoolValue");
    l_BoolValue_1.Name = "IsMenu";
    l_BoolValue_1.Value = true;
    l_BoolValue_1.Parent = l_ImageButton_0;
    local l_TextButton_0 = Instance.new("TextButton");
    l_TextButton_0.BorderSizePixel = 2;
    local l_l_TextButton_0_0 = l_TextButton_0;
    l_l_TextButton_0_0.Name = "Bar";
    l_l_TextButton_0_0.BackgroundColor3 = v106;
    l_l_TextButton_0_0.BorderColor3 = v106:lerp(Color3.new(0, 0, 0), 0.2);
    l_l_TextButton_0_0.Size = v3;
    l_l_TextButton_0_0.Parent = l_ImageButton_0;
    l_l_TextButton_0_0.Position = UDim2.new(0, 0, 0, 0);
    l_l_TextButton_0_0.Text = v105;
    l_l_TextButton_0_0.AutoButtonColor = false;
    l_l_TextButton_0_0.MouseButton1Click:Connect(function(_) --[[ Line: 246 ]]
        -- upvalues: l_ImageButton_0 (copy), v87 (ref), v102 (ref)
        local l_l_ImageButton_0_0 = l_ImageButton_0;
        if l_l_ImageButton_0_0.IsOpen.Value then
            v87(l_l_ImageButton_0_0);
            return;
        else
            v102(l_l_ImageButton_0_0);
            return;
        end;
    end);
    local l_ScrollingFrame_0 = Instance.new("ScrollingFrame");
    l_ScrollingFrame_0.BorderSizePixel = 2;
    l_TextButton_0 = l_ScrollingFrame_0;
    l_TextButton_0.Name = "Content";
    l_ScrollingFrame_0 = v106:lerp(Color3.new(0, 0, 0), 0.2);
    l_TextButton_0.BackgroundColor3 = l_ScrollingFrame_0;
    l_TextButton_0.BorderColor3 = l_ScrollingFrame_0:lerp(Color3.new(0, 0, 0), 0.2);
    l_TextButton_0.Size = UDim2.new(0, v2.Width.Offset, 0, v2.Height.Offset - v3.Height.Offset);
    l_TextButton_0.CanvasSize = v2;
    l_TextButton_0.Parent = l_ImageButton_0;
    l_TextButton_0.Position = UDim2.new(0, 0, 0, v3.Y.Offset);
    l_TextButton_0.BackgroundTransparency = 0;
    l_Folder_1.Parent = l_ImageButton_0;
    l_Folder_0.Parent = l_ImageButton_0;
    return l_ImageButton_0;
end;
local function v127(v119, v120) --[[ Line: 268 ]] --[[ Name: addChildMenu ]]
    -- upvalues: v87 (copy), v102 (copy)
    local l_ChildMenus_0 = v119.ChildMenus;
    local v122 = #l_ChildMenus_0:GetChildren();
    v120.Parent = l_ChildMenus_0;
    v120.Position = UDim2.new(0, 0, 0, 0);
    local v123 = v122 * 64;
    local l_ImageButton_1 = Instance.new("ImageButton");
    l_ImageButton_1.BorderSizePixel = 0;
    l_ImageButton_1.Size = UDim2.new(0, 64, 0, 64);
    l_ImageButton_1.BackgroundColor3 = v120.Bar.BackgroundColor3;
    l_ImageButton_1.Parent = v119.ChildTabs;
    l_ImageButton_1.Position = UDim2.new(0, 0, 0, v123);
    l_ImageButton_1.MouseButton1Click:Connect(function(_) --[[ Line: 286 ]]
        -- upvalues: v120 (copy), v87 (ref), v102 (ref)
        local l_v120_0 = v120;
        if l_v120_0.IsOpen.Value then
            v87(l_v120_0);
            return;
        else
            v102(l_v120_0);
            return;
        end;
    end);
    v87(v120, true);
end;
v0.MakeMenu = function(_, v129, v130) --[[ Line: 292 ]] --[[ Name: MakeMenu ]]
    -- upvalues: v118 (copy)
    return (v118(v129, v130));
end;
v0.MenuAddRow = function(_, v132, v133) --[[ Line: 296 ]] --[[ Name: MenuAddRow ]]
    -- upvalues: v3 (copy)
    local l_NumRows_1 = v132.NumRows;
    local l_Value_1 = l_NumRows_1.Value;
    local v136 = 8 + l_Value_1 * (8 + v3.Y.Offset);
    v133.Parent = v132.Content;
    v133.Position = UDim2.new(0, 0, 0, v136);
    l_NumRows_1.Value = l_Value_1 + 1;
end;
v0.MenuAddChild = function(_, v138, v139) --[[ Line: 300 ]] --[[ Name: MenuAddChild ]]
    -- upvalues: v127 (copy)
    v127(v138, v139);
end;
v0.MenuMakeIsolatedSelfInvisible = function(_, v141) --[[ Line: 304 ]] --[[ Name: MenuMakeIsolatedSelfInvisible ]]
    v141.Bar.Visible = false;
    v141.Content.Visible = false;
end;
local function _() --[[ Line: 310 ]] --[[ Name: getMenus ]]
    return (game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Menus"));
end;
v0.GetMenus = function(_) --[[ Line: 318 ]] --[[ Name: GetMenus ]]
    return (game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Menus"));
end;
v0.GetMenu = function(_, v145) --[[ Line: 322 ]] --[[ Name: GetMenu ]]
    return game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("Menus").ChildMenus:FindFirstChild(v145);
end;
v0.ToggleMenu = function(_, v147) --[[ Line: 327 ]] --[[ Name: ToggleMenu ]]
    -- upvalues: v0 (copy), v87 (copy), v102 (copy)
    local l_v0_Menu_0 = v0:GetMenu(v147);
    if l_v0_Menu_0 then
        if l_v0_Menu_0.IsOpen.Value then
            v87(l_v0_Menu_0);
            return;
        else
            v102(l_v0_Menu_0);
        end;
    end;
end;
v0.OnMenuOpen = function(_, v150, v151) --[[ Line: 335 ]] --[[ Name: OnMenuOpen ]]
    -- upvalues: v6 (copy)
    if v6[v150] == nil then
        v6[v150] = {};
    end;
    table.insert(v6[v150], v151);
end;
local _ = function(v152, v153) --[[ Line: 347 ]] --[[ Name: makeShop ]]
    -- upvalues: v4 (copy), v2 (copy), v3 (copy), v87 (copy), v102 (copy)
    local l_ImageButton_2 = Instance.new("ImageButton");
    l_ImageButton_2.Name = "ShopGui";
    l_ImageButton_2.Size = v4;
    l_ImageButton_2.BackgroundTransparency = 1;
    local l_ImageButton_3 = Instance.new("ImageButton");
    l_ImageButton_3.Name = v152;
    l_ImageButton_3.Size = v2;
    l_ImageButton_3.BackgroundTransparency = 1;
    local l_TextButton_1 = Instance.new("TextButton");
    l_TextButton_1.BorderSizePixel = 2;
    local l_l_TextButton_1_0 = l_TextButton_1;
    l_l_TextButton_1_0.Name = "Bar";
    l_l_TextButton_1_0.BackgroundColor3 = v153;
    l_l_TextButton_1_0.BorderColor3 = v153:lerp(Color3.new(0, 0, 0), 0.2);
    l_l_TextButton_1_0.Size = v3;
    l_l_TextButton_1_0.Parent = l_ImageButton_3;
    l_l_TextButton_1_0.Position = UDim2.new(0, 0, 0, 0);
    l_l_TextButton_1_0.Text = v152;
    l_l_TextButton_1_0.AutoButtonColor = false;
    l_l_TextButton_1_0.MouseButton1Click:Connect(function(_) --[[ Line: 377 ]]
        -- upvalues: l_ImageButton_3 (copy), v87 (ref), v102 (ref)
        local l_l_ImageButton_3_0 = l_ImageButton_3;
        if l_l_ImageButton_3_0.IsOpen.Value then
            v87(l_l_ImageButton_3_0);
            return;
        else
            v102(l_l_ImageButton_3_0);
            return;
        end;
    end);
    local l_ScrollingFrame_1 = Instance.new("ScrollingFrame");
    l_ScrollingFrame_1.BorderSizePixel = 2;
    l_TextButton_1 = l_ScrollingFrame_1;
    l_TextButton_1.Name = "Content";
    l_ScrollingFrame_1 = v153:lerp(Color3.new(0, 0, 0), 0.2);
    l_TextButton_1.BackgroundColor3 = l_ScrollingFrame_1;
    l_TextButton_1.BorderColor3 = l_ScrollingFrame_1:lerp(Color3.new(0, 0, 0), 0.2);
    l_TextButton_1.Size = UDim2.new(0, v2.Width.Offset, 0, v2.Height.Offset - v3.Height.Offset);
    l_TextButton_1.CanvasSize = v2;
    l_TextButton_1.Parent = l_ImageButton_3;
    l_TextButton_1.Position = UDim2.new(0, 0, 0, v3.Y.Offset);
    l_TextButton_1.BackgroundTransparency = 0;
    childTabs.Parent = l_ImageButton_3;
    children.Parent = l_ImageButton_3;
    return l_ImageButton_3;
end;
return v0;