local v0 = {};
local v1 = nil;
local v2 = Vector2.new(0.5, 0.5);
GetBoundingBox = function(v3, v4) --[[ Line: 14 ]] --[[ Name: GetBoundingBox ]]
    if type(v3) == "userdata" then
        v3 = v3:GetDescendants();
    end;
    if not v4 then
        v4 = CFrame.new();
    end;
    local v5 = nil;
    local v6 = nil;
    local v7 = nil;
    local v8 = nil;
    local v9 = nil;
    local v10 = nil;
    for _, v12 in pairs(v3) do
        if v12:IsA("BasePart") then
            if not v5 then
                v5 = v12.Position.X;
                v6 = v12.Position.Y;
                v7 = v12.Position.Z;
                v8 = v5;
                v9 = v6;
                v10 = v7;
            end;
            local v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24 = v4:toObjectSpace(v12.CFrame):components();
            v16 = math.abs(v16);
            v17 = math.abs(v17);
            v18 = math.abs(v18);
            v19 = math.abs(v19);
            v20 = math.abs(v20);
            v21 = math.abs(v21);
            v22 = math.abs(v22);
            v23 = math.abs(v23);
            v24 = math.abs(v24);
            local l_x_0 = v12.Size.x;
            local l_y_0 = v12.Size.y;
            local l_z_0 = v12.Size.z;
            local v28 = v16 * l_x_0 + v17 * l_y_0 + v18 * l_z_0;
            local v29 = v19 * l_x_0 + v20 * l_y_0 + v21 * l_z_0;
            local v30 = v22 * l_x_0 + v23 * l_y_0 + v24 * l_z_0;
            local v31 = v13 - v28;
            if v31 < v5 then
                v5 = v31;
            end;
            local v32 = v14 - v29;
            if v32 < v6 then
                v6 = v32;
            end;
            local v33 = v15 - v30;
            if v33 < v7 then
                v7 = v33;
            end;
            local v34 = v13 + v28;
            if v8 < v34 then
                v8 = v34;
            end;
            local v35 = v14 + v29;
            if v9 < v35 then
                v9 = v35;
            end;
            local v36 = v15 + v30;
            if v10 < v36 then
                v10 = v36;
            end;
        end;
    end;
    if v5 then
        return v4:toWorldSpace(CFrame.new((v5 + v8) / 2, (v6 + v9) / 2, (v7 + v10) / 2)), (Vector3.new(v8 - v5, v9 - v6, v10 - v7));
    else
        return nil;
    end;
end;
local v53 = {
    SetX = function(v37, v38) --[[ Line: 58 ]]
        -- upvalues: v2 (copy)
        v37.Icon.Position = UDim2.new(v38 + v2.X, 0, v2.Y, 0);
    end, 
    DisplayInViewport = function(v39, v40) --[[ Line: 62 ]]
        -- upvalues: v2 (copy)
        if v39.ViewportTarget == v40 then
            return;
        else
            v39.ViewportTarget = v40;
            local l_Viewport_0 = v39.Viewport;
            if not l_Viewport_0 then
                l_Viewport_0 = Instance.new("ViewportFrame");
                l_Viewport_0.AnchorPoint = v2;
                l_Viewport_0.Size = UDim2.new(1, 0, 1, 0);
                l_Viewport_0.Position = UDim2.new(v2.X, 0, v2.Y, 0);
                l_Viewport_0.BackgroundColor3 = Color3.new(0, 0, 0);
                l_Viewport_0.BorderSizePixel = 0;
                l_Viewport_0.BackgroundTransparency = 1;
                l_Viewport_0.Parent = v39.Icon;
                v39.Viewport = l_Viewport_0;
                local l_Camera_0 = Instance.new("Camera");
                l_Camera_0.FieldOfView = 30;
                l_Viewport_0.CurrentCamera = l_Camera_0;
                l_Camera_0.Parent = l_Viewport_0;
            end;
            local v43 = v40:Clone();
            v39.ViewportDummy = v43;
            if v43:IsA("BasePart") then
                local l_Model_0 = Instance.new("Model");
                l_Model_0.PrimaryPart = v43;
                v43.Parent = l_Model_0;
                v43 = l_Model_0;
            elseif v43:IsA("Tool") then
                local l_Model_1 = Instance.new("Model");
                v43.Parent = l_Model_1;
                if v43:FindFirstChild("BoundingBox") then
                    l_Model_1.PrimaryPart = v43:FindFirstChild("BoundingBox");
                else
                    l_Model_1.PrimaryPart = v43:FindFirstChild("Handle");
                end;
                v43 = l_Model_1;
            end;
            if not v43:IsA("Model") then
                error("cannot display type " .. tostring((typeof(v43))) .. " in backpack button viewport");
            end;
            if not v43.PrimaryPart then
                error("must set a primary part to all models to use in backpack button viewport");
            end;
            local _ = v43:GetPrimaryPartCFrame();
            local v47, v48 = GetBoundingBox(v43);
            print(v40.Name .. " oSize: " .. tostring(v48));
            local _, v50 = v43:GetBoundingBox();
            local v51 = -Vector3.new(-1, 0, 2, 0).Unit * Vector3.new(v50.Y, v50.Y, v50.Y) * 3.14;
            local v52 = CFrame.new(v47.Position + v51, v47.Position);
            l_Viewport_0.CurrentCamera.CFrame = v52;
            v43.Parent = v39.Viewport;
            return;
        end;
    end
};
local v68 = {
    ArrangeButtons = function(v54) --[[ Line: 169 ]]
        -- upvalues: v2 (copy)
        local v55 = #v54.Buttons;
        if v55 <= 0 then
            return;
        else
            local v56 = 1 + v54.StrideX;
            local v57 = v55 + (v55 - 1) * v54.StrideX;
            local v58 = v2.X + v57 * -0.5;
            for v59, v60 in ipairs(v54.Buttons) do
                v60:SetX(v58 + v56 * (v59 - 1));
            end;
            return;
        end;
    end, 
    MakeButton = function(v61) --[[ Line: 193 ]]
        -- upvalues: v2 (copy), v53 (copy)
        local l_ImageButton_0 = Instance.new("ImageButton");
        l_ImageButton_0.BackgroundTransparency = 0.5;
        l_ImageButton_0.BorderSizePixel = 0;
        l_ImageButton_0.AnchorPoint = v2;
        l_ImageButton_0.Size = UDim2.new(1, 0, 1, 0);
        l_ImageButton_0.Parent = v61.Frame;
        local v63 = {
            Icon = l_ImageButton_0, 
            ViewportTarget = nil, 
            ViewportDummy = nil, 
            Viewport = nil
        };
        for v64, v65 in pairs(v53) do
            v63[v64] = v65;
        end;
        table.insert(v61.Buttons, v63);
        v61:ArrangeButtons();
        return v63;
    end, 
    RemoveButton = function(_, _) --[[ Line: 222 ]]

    end
};
local function v74(v69, v70) --[[ Line: 230 ]] --[[ Name: createGui ]]
    -- upvalues: v68 (copy)
    if not v70 then
        v70 = {};
    end;
    local v71 = {
        Frame = v69, 
        StrideX = v70.StrixeX or 0.1, 
        Buttons = {}
    };
    for v72, v73 in pairs(v68) do
        v71[v72] = v73;
    end;
    return v71;
end;
v0.Init = function(v75) --[[ Line: 263 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v74 (copy)
    game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    local l_BackpackGui_0 = v75:WaitForChild("BackpackGui");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_BackpackGui_0);
    v1 = v74(l_BackpackGui_0);
    spawn(function() --[[ Line: 275 ]]
        -- upvalues: v1 (ref)
        local _ = game.Workspace.BasicCamBee;
        local v78 = {};
        for _, v80 in ipairs(game.ReplicatedStorage.CollectorModels:GetChildren()) do
            table.insert(v78, v80);
        end;
        for v81 = 1, #v78 do
            v1:MakeButton():DisplayInViewport(v78[1 + (v81 - 1) % #v78]);
        end;
    end);
end;
return v0;