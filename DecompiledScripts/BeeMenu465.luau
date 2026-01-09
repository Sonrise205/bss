local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeTypes);
local v2 = require(game.ReplicatedStorage.Menus);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
local v4 = require(game.ReplicatedStorage.HoneycombFileTools);
local v5 = require(game.ReplicatedStorage.ScreenInfo);
local l_Value_0 = script:WaitForChild("Color").Value;
local v7 = l_Value_0:lerp(Color3.fromRGB(255, 255, 255), 0.25);
local v8 = require(game.ReplicatedStorage.Gui.BeeTypeInfoBox);
local v9 = Color3.fromRGB(27, 42, 53);
local v10 = {};
local v11 = {};
for _, v13 in ipairs(v1.GetColorNames()) do
    v10[v13] = v1.ColorNameToColor3(v13):lerp(Color3.new(0, 0, 0), 0.15);
    v11[v13] = v10[v13];
end;
local function v22() --[[ Line: 38 ]] --[[ Name: makeProtoBeeTypeRow ]]
    -- upvalues: v1 (copy), v7 (copy), v9 (copy)
    local l_v1_Type_0 = v1:GetType("Basic");
    local l_ImageButton_0 = Instance.new("ImageButton");
    l_ImageButton_0.BackgroundColor3 = v7;
    l_ImageButton_0.BorderSizePixel = 0;
    l_ImageButton_0.ImageTransparency = 1;
    l_ImageButton_0.AutoButtonColor = true;
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "TextBackground";
    l_Frame_0.BorderSizePixel = 0;
    l_Frame_0.BackgroundTransparency = 0.3;
    l_Frame_0.BackgroundColor3 = Color3.new(1, 1, 1);
    l_Frame_0.Parent = l_ImageButton_0;
    l_Frame_0.Size = UDim2.new(0.675, 0, 1, 0);
    l_Frame_0.Position = UDim2.new(0.32499999999999996, 0, 0, 0);
    l_Frame_0.Selectable = false;
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.ImageColor3 = Color3.fromRGB(27, 42, 53);
    l_ImageLabel_0.Image = script.StarIcon.Texture;
    l_ImageLabel_0.ImageTransparency = 0.5;
    l_ImageLabel_0.Name = "StarIcon";
    l_ImageLabel_0.Size = UDim2.new(0.1, 0, 0.25, 0);
    l_ImageLabel_0.Position = UDim2.new(0.875, 0, 0.05, 0);
    l_ImageLabel_0.Parent = l_ImageButton_0;
    l_ImageLabel_0.Selectable = false;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "TypeName";
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.Parent = l_ImageButton_0;
    l_TextLabel_0.BackgroundColor3 = Color3.new(255, 255, 255);
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.Text = "Basic Bee";
    l_TextLabel_0.TextWrapped = true;
    l_TextLabel_0.TextColor3 = v9;
    l_TextLabel_0.Size = UDim2.new(0.625, 0, 0.33999999999999997, 0);
    l_TextLabel_0.Position = UDim2.new(0.35, 0, 0, 0);
    l_TextLabel_0.TextSize = 24;
    l_TextLabel_0.Selectable = false;
    local l_TextLabel_1 = Instance.new("TextLabel");
    l_TextLabel_1.Name = "Description";
    l_TextLabel_1.Font = "Highway";
    l_TextLabel_1.BorderSizePixel = 0;
    l_TextLabel_1.Parent = l_ImageButton_0;
    l_TextLabel_1.BackgroundColor3 = Color3.new(255, 255, 255);
    l_TextLabel_1.BackgroundTransparency = 1;
    l_TextLabel_1.Text = l_v1_Type_0.Description;
    l_TextLabel_1.TextWrapped = true;
    l_TextLabel_1.TextYAlignment = "Center";
    l_TextLabel_1.Size = UDim2.new(0.625, 0, 0.6200000000000001, 0);
    l_TextLabel_1.Position = UDim2.new(0.35, 0, 0.33999999999999997, 0);
    l_TextLabel_1.TextSize = 17;
    l_TextLabel_1.Selectable = false;
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.Name = "Icon";
    l_ImageLabel_1.Parent = l_ImageButton_0;
    l_ImageLabel_1.BackgroundTransparency = 0;
    l_ImageLabel_1.Position = UDim2.new(0.028124999999999997, 0, 0.125, 0);
    l_ImageLabel_1.Size = UDim2.new(0, 80, 0, 80);
    l_ImageLabel_1.ImageTransparency = 0;
    l_ImageLabel_1.BorderSizePixel = 2;
    l_ImageLabel_1.Selectable = false;
    local l_TextLabel_2 = Instance.new("TextLabel");
    l_TextLabel_2.Name = "Count";
    l_TextLabel_2.Font = "SourceSansBold";
    l_TextLabel_2.BorderSizePixel = 0;
    l_TextLabel_2.Parent = l_ImageLabel_1;
    l_TextLabel_2.BackgroundColor3 = Color3.new(255, 255, 255);
    l_TextLabel_2.BackgroundTransparency = 1;
    l_TextLabel_2.Text = "x5";
    l_TextLabel_2.TextStrokeTransparency = 0;
    l_TextLabel_2.TextColor3 = Color3.new(245, 245, 245);
    l_TextLabel_2.TextStrokeColor3 = v9;
    l_TextLabel_2.TextSize = 26;
    l_TextLabel_2.Size = UDim2.new(0.7, 0, 0.55, 0);
    l_TextLabel_2.Position = UDim2.new(0.55, 0, 0.875, 0);
    l_TextLabel_2.Selectable = false;
    return l_ImageButton_0;
end;
local v23 = nil;
local function v41(v24, v25) --[[ Line: 165 ]] --[[ Name: makeBeeTypeRow ]]
    -- upvalues: v23 (ref), v22 (copy), v5 (copy), v1 (copy), v9 (copy), v8 (copy), v3 (copy), v4 (copy), v10 (copy), v11 (copy)
    if not v23 then
        v23 = v22(v25);
        v5.ResizeGui(v23);
    end;
    local l_v1_Type_1 = v1:GetType(v24);
    local v27 = v23:Clone();
    v27.Size = v25.VisibleRowSize();
    v27.TextBackground.BackgroundColor3 = l_v1_Type_1.ColorType3:lerp(Color3.new(1, 1, 1), 0.25);
    v27.Icon.Image = l_v1_Type_1.FaceOutline;
    v27.Icon.ImageColor3 = l_v1_Type_1.FaceColor;
    v27.Icon.BackgroundColor3 = l_v1_Type_1.BodyColor;
    local l_TypeName_0 = v27:FindFirstChild("TypeName");
    l_TypeName_0.Text = v24 .. " Bee";
    local l_v9_0 = v9;
    if l_v1_Type_1.Rarity ~= "Common" then
        l_v9_0 = l_v1_Type_1.RarityColor3;
        l_TypeName_0.TextStrokeColor3 = v9;
    end;
    local v30 = false;
    local function v33(_) --[[ Line: 200 ]] --[[ Name: buttonPress ]]
        -- upvalues: v30 (ref), v8 (ref), v24 (copy), v25 (copy)
        if v30 then
            return;
        else
            v30 = true;
            v8.Update(v24);
            local v32 = v25.GetChild("BeeTypeInfo");
            if v32 then
                v32.Toggle();
            end;
            wait(0.2);
            v30 = false;
            return;
        end;
    end;
    if game:GetService("UserInputService").TouchEnabled then
        v27.TouchTap:connect(v33);
    else
        v27.MouseButton1Click:connect(v33);
    end;
    local v34 = v3:Get("Honeycomb");
    local v35 = v4.CountType(v34, v24);
    local v36 = v3:Get("DiscoveredBees");
    local v37 = false;
    for _, v39 in ipairs(v36) do
        if v39 == v24 then
            v37 = true;
            break;
        end;
    end;
    if require(game.ReplicatedStorage.HoneycombFileTools).HasGiftedType(v34, v24) then
        v27.StarIcon.ImageTransparency = 0;
    elseif require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesMap(v3:Get())[v24] then
        v27.StarIcon.ImageTransparency = 0.85;
    else
        v27.StarIcon.ImageTransparency = 1;
    end;
    local l_Description_0 = v27:FindFirstChild("Description");
    if v37 then
        l_Description_0.Text = l_v1_Type_1.Description;
        l_TypeName_0.TextColor3 = l_v9_0;
        v27.Icon.ImageTransparency = 0;
        v27.Icon.BackgroundTransparency = 0;
        v27.BackgroundColor3 = v10[l_v1_Type_1.ColorType];
        if l_v1_Type_1.Rarity ~= "Common" then
            l_TypeName_0.TextStrokeTransparency = 0;
        end;
        if v35 > 0 then
            v27.Icon.Count.Text = "x" .. v35;
        else
            v27.Icon.Count.Text = "";
        end;
    else
        l_Description_0.Text = "(Undiscovered)";
        l_Description_0.TextTransparency = 0.5;
        v27.Icon.Count.Text = "";
        v27.BackgroundColor3 = v11[l_v1_Type_1.ColorType];
        l_TypeName_0.TextColor3 = l_v9_0:lerp(Color3.new(0.7, 0.7, 0.7), 0.5);
        if l_v1_Type_1.Rarity ~= "Common" then
            l_TypeName_0.TextStrokeTransparency = 0.45;
        end;
        v27.Icon.ImageTransparency = 0.55;
        v27.Icon.BackgroundTransparency = 0.55;
    end;
    return v27;
end;
v0.Create = function() --[[ Line: 326 ]] --[[ Name: Create ]]
    -- upvalues: v2 (copy), l_Value_0 (copy), v8 (copy), v5 (copy), v3 (copy), v10 (copy), v1 (copy), v9 (copy), v41 (copy)
    local v42 = v2.Make("Bees", l_Value_0);
    v42.SetRowHeightScale(1.5);
    v42.HasTab = true;
    v42.Decal = script:WaitForChild("Icon").Texture;
    v42.BackgroundTransparency = 0.2;
    local v43 = v8.Create();
    v42.AddChild(v43);
    local _, v45 = v5.GetTileSize();
    v42.AddRow(function() --[[ Line: 346 ]]
        -- upvalues: v3 (ref), v42 (copy), v10 (ref), v45 (copy)
        local v46 = v3:Get();
        local v47 = require(game.ReplicatedStorage.HoneycombFileTools).Count(v46.Honeycomb);
        local v48 = nil;
        v48 = "You Have " .. v47 .. " Bees";
        local l_TextLabel_3 = Instance.new("TextLabel");
        l_TextLabel_3.Name = "EmptyMessage";
        local l_RowSize_0 = v42.RowSize;
        l_TextLabel_3.Size = UDim2.new(l_RowSize_0.X.Scale, l_RowSize_0.X.Offset, l_RowSize_0.Y.Scale, (math.floor(l_RowSize_0.Y.Offset * 0.25 + 0.5)));
        l_TextLabel_3.BackgroundColor3 = v10.None:lerp(Color3.new(1, 1, 1), 0.5);
        l_TextLabel_3.BackgroundTransparency = 0;
        l_TextLabel_3.BorderSizePixel = 0;
        l_TextLabel_3.TextSize = 18 * v45;
        l_TextLabel_3.Font = "Highway";
        l_TextLabel_3.TextTransparency = 0;
        l_TextLabel_3.Text = v48;
        return l_TextLabel_3;
    end);
    v42.AddRow(function() --[[ Line: 390 ]]
        -- upvalues: v3 (ref), v42 (copy), v10 (ref), v45 (copy)
        local v51 = v3:Get();
        local v52 = require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(v51);
        local v53 = nil;
        v53 = "You've Discovered " .. v52 .. " Types of Bees";
        local l_TextLabel_4 = Instance.new("TextLabel");
        l_TextLabel_4.Name = "EmptyMessage";
        local l_RowSize_1 = v42.RowSize;
        l_TextLabel_4.Size = UDim2.new(l_RowSize_1.X.Scale, l_RowSize_1.X.Offset, l_RowSize_1.Y.Scale, (math.floor(l_RowSize_1.Y.Offset * 0.25 + 0.5)));
        l_TextLabel_4.BackgroundColor3 = v10.None:lerp(Color3.new(1, 1, 1), 0.5);
        l_TextLabel_4.BackgroundTransparency = 0;
        l_TextLabel_4.BorderSizePixel = 0;
        l_TextLabel_4.TextSize = 18 * v45;
        l_TextLabel_4.Font = "Highway";
        l_TextLabel_4.TextTransparency = 0;
        l_TextLabel_4.Text = v53;
        return l_TextLabel_4;
    end);
    local v56 = v1.GetRarityNames();
    local v57 = v1.GetRarityColors();
    for _, v59 in ipairs(v56) do
        v42.AddRow(function() --[[ Line: 458 ]]
            -- upvalues: v59 (copy), v45 (copy), v57 (copy), v9 (ref), v42 (copy)
            local l_TextLabel_5 = Instance.new("TextLabel");
            l_TextLabel_5.Name = "TypeName";
            l_TextLabel_5.Font = "Highway";
            l_TextLabel_5.BorderSizePixel = 0;
            l_TextLabel_5.Text = v59 .. " Bees";
            l_TextLabel_5.TextTransparency = 0;
            l_TextLabel_5.TextSize = 30 * v45;
            l_TextLabel_5.BackgroundTransparency = 1;
            l_TextLabel_5.TextColor3 = v57[v59];
            l_TextLabel_5.TextStrokeColor3 = v9;
            l_TextLabel_5.TextStrokeTransparency = 0;
            l_TextLabel_5.TextYAlignment = Enum.TextYAlignment.Bottom;
            local l_RowSize_2 = v42.RowSize;
            l_TextLabel_5.Size = UDim2.new(l_RowSize_2.X.Scale, l_RowSize_2.X.Offset, l_RowSize_2.Y.Scale, (math.floor(l_RowSize_2.Y.Offset * 0.35 + 0.5)));
            local v62 = l_TextLabel_5:Clone();
            v62.Size = UDim2.new(1, 0, 1, 0);
            v62.Position = UDim2.new(0, -2 * v45, 0, -2 * v45);
            v62.Parent = l_TextLabel_5;
            l_TextLabel_5.TextColor3 = v9;
            l_TextLabel_5.TextTransparency = 0.4;
            l_TextLabel_5.TextStrokeTransparency = 0.4;
            return l_TextLabel_5;
        end);
        local l_v1_TypesOfRarity_0 = v1:GetTypesOfRarity(v59);
        for _, v65 in ipairs(l_v1_TypesOfRarity_0) do
            if not v1:Get(v65).Hidden then
                v42.AddRow(function() --[[ Line: 510 ]]
                    -- upvalues: v41 (ref), v65 (copy), v42 (copy)
                    return (v41(v65, v42));
                end);
            end;
        end;
    end;
    v3:OnRefresh(function() --[[ Line: 515 ]]
        -- upvalues: v42 (copy)
        if v42.IsOpen then
            v42.ConstructContent();
        end;
    end);
    return v42;
end;
return v0;