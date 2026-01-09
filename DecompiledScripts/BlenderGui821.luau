local v0 = {};
local v1 = nil;
local v2 = nil;
local v3 = nil;
local v4 = nil;
local _ = {};
local v6 = -1;
local v7 = false;
local v8 = nil;
local v9 = {
    "RedExtract", 
    "BlueExtract", 
    "Enzymes", 
    "Oil", 
    "Glue", 
    "TropicalDrink", 
    "Gumdrops", 
    "MoonCharm", 
    "Glitter", 
    "StarJelly", 
    "PurplePotion", 
    "SoftWax", 
    "HardWax", 
    "SwirledWax", 
    "CausticWax", 
    "FieldDice", 
    "SmoothDice", 
    "LoadedDice", 
    "SuperSmoothie", 
    "Turpentine"
};
local v10 = -1;
local v11 = false;
local v12 = 0;
local v13 = nil;
local v14 = false;
local v15 = nil;
local function v23() --[[ Line: 75 ]] --[[ Name: updateIngredientQuantities ]]
    -- upvalues: v2 (ref), v8 (ref), v10 (ref)
    local v16 = require(game.ReplicatedStorage.ItemPackages);
    local l_IngredientsFrame_0 = v2.IngredientsFrame;
    local l_Ingredients_0 = v8.Ingredients;
    for v19 = 1, 4 do
        local l_l_IngredientsFrame_0_FirstChild_0 = l_IngredientsFrame_0:FindFirstChild("Ingredient" .. v19);
        if v19 <= #l_Ingredients_0 then
            local v21 = l_Ingredients_0[v19];
            l_l_IngredientsFrame_0_FirstChild_0.Visible = true;
            l_l_IngredientsFrame_0_FirstChild_0.Image = v16.Icon(v21);
            l_l_IngredientsFrame_0_FirstChild_0.AmountLabel.Text = "x" .. v21.Amount * v10;
            local l_Size_0 = l_l_IngredientsFrame_0_FirstChild_0.Size;
            l_l_IngredientsFrame_0_FirstChild_0.Size = UDim2.new();
            l_l_IngredientsFrame_0_FirstChild_0.Size = l_Size_0;
        else
            l_l_IngredientsFrame_0_FirstChild_0.Visible = false;
        end;
    end;
end;
v0.Open = function() --[[ Line: 106 ]] --[[ Name: Open ]]
    -- upvalues: v1 (ref), v9 (copy), v0 (copy), v14 (ref), v15 (ref), v13 (ref)
    if v1.Visible then
        return;
    else
        local v24 = require(game.ReplicatedStorage.CameraTools);
        v24.DisablePlayerMovement();
        v24.EnableBlur("Blender");
        require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
        local v25 = require(game.ReplicatedStorage.ClientStatCache):Get("BlenderState");
        local v26 = 1;
        local v27 = 1;
        if v25 then
            for v28, v29 in ipairs(v9) do
                if v29 == v25.Recipe then
                    v26 = v28;
                    v27 = v25.Count;
                    break;
                end;
            end;
        end;
        v0.FocusRecipe(v26);
        v0.SetSelectedQuantity(v27);
        if v25 then
            v0.OpenProgressInfo();
        end;
        local l_GuiService_0 = game.GuiService;
        v14 = l_GuiService_0.GuiNavigationEnabled;
        v15 = l_GuiService_0.SelectedObject;
        if require(game.ReplicatedStorage.ClientStatTools).HasFlag("RedeemedOfflineVoucher") then
            v1:FindFirstChild("InGameReminder", true).Text = "You've redeemed the Offline Voucher! The Blender will continue running for up to 24 hours while you are offline.";
        end;
        v1.Visible = true;
        if v13 then
            v13();
        end;
        return;
    end;
end;
v0.Close = function() --[[ Line: 167 ]] --[[ Name: Close ]]
    -- upvalues: v1 (ref), v13 (ref), v0 (copy), v6 (ref), v14 (ref), v15 (ref)
    if not v1.Visible then
        return;
    else
        v1.Visible = false;
        if v13 then
            v13();
        end;
        v0.CloseProgressInfo();
        v6 = -1;
        local v31 = require(game.ReplicatedStorage.CameraTools);
        v31.EnablePlayerMovement();
        v31.DisableBlur("Blender");
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        local l_GuiService_1 = game:GetService("GuiService");
        l_GuiService_1.GuiNavigationEnabled = v14;
        if v14 then
            l_GuiService_1.SelectedObject = v15;
            if v15 then
                print("selectedObj " .. v15.Name);
                return;
            end;
        else
            l_GuiService_1.SelectedObject = nil;
        end;
        return;
    end;
end;
v0.FocusRecipe = function(v33) --[[ Line: 219 ]] --[[ Name: FocusRecipe ]]
    -- upvalues: v9 (copy), v6 (ref), v8 (ref), v7 (ref), v2 (ref), v1 (ref), v23 (copy)
    v33 = 1 + (v33 - 1) % #v9;
    if v33 == v6 then
        return;
    else
        v6 = v33;
        local v34 = require(game.ReplicatedStorage.BlenderRecipes);
        local v35 = v9[v33];
        v8 = v34.Get(v35);
        local v36 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local v37 = require(game.ReplicatedStorage.ItemPackages);
        v7 = true;
        for _, v39 in ipairs(v8.Ingredients) do
            if not v37.PlayerHas(v39, v36) then
                v7 = false;
                break;
            end;
        end;
        local v40 = require(game.ReplicatedStorage.EggTypes).Get(v35);
        v2.Description.Text = v40.Description;
        v2.RecipeName.Text = "- " .. v40.DisplayName .. " -";
        v2.Item.Image = v40.ProportionateIcon;
        local l_SelectButton_0 = v1.Box.SelectBox.SelectButton;
        l_SelectButton_0.Text = "Make " .. v40.DisplayName;
        if v7 then
            l_SelectButton_0.BackgroundTransparency = 0;
            l_SelectButton_0.TextTransparency = 0;
            l_SelectButton_0.AutoButtonColor = true;
        else
            l_SelectButton_0.BackgroundTransparency = 0.5;
            l_SelectButton_0.TextTransparency = 0.5;
            l_SelectButton_0.AutoButtonColor = false;
        end;
        v1.Box.PageNumber.Text = v33 .. " / " .. #v9;
        v23();
        return;
    end;
end;
v0.SetSelectedQuantity = function(v42) --[[ Line: 286 ]] --[[ Name: SetSelectedQuantity ]]
    -- upvalues: v8 (ref), v10 (ref), v4 (ref), v11 (ref), v23 (copy)
    if not v8 then
        return;
    else
        v10 = v42;
        if v42 <= 1 then
            v4.MinusButton.BackgroundTransparency = 0.5;
            v4.MinusButton.TextTransparency = 0.5;
        else
            v4.MinusButton.BackgroundTransparency = 0;
            v4.MinusButton.TextTransparency = 0;
        end;
        local v43 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local v44 = require(game.ReplicatedStorage.ItemPackages);
        v11 = true;
        for _, v46 in ipairs(v8.Ingredients) do
            local v47 = {};
            for v48, v49 in pairs(v46) do
                v47[v48] = v49;
            end;
            v47.Amount = math.floor(v47.Amount * (v42 + 1) + 0.5);
            v47.Alert = true;
            if not v44.PlayerHas(v47, v43) then
                v11 = false;
                break;
            end;
        end;
        if v11 then
            v4.PlusButton.BackgroundTransparency = 0;
            v4.PlusButton.TextTransparency = 0;
        else
            v4.PlusButton.BackgroundTransparency = 0.5;
            v4.PlusButton.TextTransparency = 0.5;
        end;
        v4.QuantityLabel.Text = v42;
        v23();
        return;
    end;
end;
v0.OpenQuantitySelect = function() --[[ Line: 354 ]] --[[ Name: OpenQuantitySelect ]]
    -- upvalues: v9 (copy), v6 (ref), v0 (copy), v4 (ref)
    local v50 = v9[v6];
    local _ = require(game.ReplicatedStorage.BlenderRecipes).Get(v50);
    v0.SetSelectedQuantity(1);
    v4.Visible = true;
end;
v0.CloseQuantitySelect = function() --[[ Line: 373 ]] --[[ Name: CloseQuantitySelect ]]
    -- upvalues: v4 (ref), v0 (copy)
    v4.Visible = false;
    v0.SetSelectedQuantity(1);
end;
v0.UpdateProgressInfo = function() --[[ Line: 385 ]] --[[ Name: UpdateProgressInfo ]]
    -- upvalues: v8 (ref), v9 (copy), v6 (ref), v3 (ref), v12 (ref)
    if not v8 then
        return;
    else
        local v52 = require(game.ReplicatedStorage.ClientStatCache);
        local v53 = v52:Get("BlenderState");
        if not v53 then
            return;
        else
            local v54 = v9[v6];
            local v55 = require(game.ReplicatedStorage.EggTypes).Get(v54);
            v3.ActionLabel.Text = "Crafting " .. v55.DisplayName .. "...";
            v3.Item.Image = v55.Icon;
            local v56 = v12 + 1;
            v12 = v56;
            local l_v8_0 = v8;
            spawn(function() --[[ Line: 412 ]]
                -- upvalues: v12 (ref), v56 (copy), v52 (copy), v53 (copy), l_v8_0 (copy), v8 (ref), v3 (ref)
                while v12 == v56 do
                    local v58 = v52:Get("PlaytimeAtLoad");
                    if v58 then
                        local v59 = v52:Get("LoadTime");
                        if v59 then
                            local v60 = v52:Get("OfflineProgressTime") or 0;
                            local v61 = require(game.ReplicatedStorage.OsTime)() - v59;
                            local v62 = v58 + v60 + v61 - v53.StartTime;
                            local l_Count_0 = v53.Count;
                            local v64 = l_Count_0 * l_v8_0.Time;
                            local v65 = math.clamp(v62 / v64, 0, 1);
                            local v66 = v64 - v62;
                            local v67 = math.ceil((l_Count_0 - math.floor(math.floor(v65 * l_Count_0) / v8.AutoCompletePerTicket) * v8.AutoCompletePerTicket) / v8.AutoCompletePerTicket);
                            v3.TicketButton.Text = "Speed Up for " .. v67 .. " Ticket";
                            if v67 > 1 then
                                v3.TicketButton.Text = v3.TicketButton.Text .. "s";
                            end;
                            v3.ProgressBar.FillBar.Size = UDim2.new(v65, 0, 1, 0);
                            local v68 = math.floor(v65 * l_Count_0);
                            v3.Item.AmountLabel.Text = v68 .. " / " .. v53.Count;
                            if v53.Count <= v68 then
                                v3.EndButton.BackgroundColor3 = Color3.fromRGB(26, 204, 36);
                                v3.EndButton.BorderColor3 = Color3.fromRGB(43, 143, 58);
                                v3.TicketButton.Visible = false;
                            else
                                v3.EndButton.BackgroundColor3 = Color3.fromRGB(201, 39, 28);
                                v3.EndButton.BorderColor3 = Color3.fromRGB(104, 23, 16);
                                v3.TicketButton.Visible = true;
                            end;
                            v3.ProgressBar.TimeLabel.Text = require(game.ReplicatedStorage.TimeString)(v66);
                            wait(1);
                        else
                            break;
                        end;
                    else
                        break;
                    end;
                end;
            end);
            return;
        end;
    end;
end;
v0.OpenProgressInfo = function() --[[ Line: 493 ]] --[[ Name: OpenProgressInfo ]]
    -- upvalues: v0 (copy), v3 (ref)
    v0.UpdateProgressInfo();
    v3.Visible = true;
    v0.CloseQuantitySelect();
end;
v0.CloseProgressInfo = function() --[[ Line: 502 ]] --[[ Name: CloseProgressInfo ]]
    -- upvalues: v12 (ref), v3 (ref)
    v12 = v12 + 1;
    v3.Visible = false;
end;
v0.PlaceOrder = function(_) --[[ Line: 512 ]] --[[ Name: PlaceOrder ]]
    -- upvalues: v8 (ref), v9 (copy), v6 (ref), v10 (ref), v0 (copy)
    if not v8 then
        return false;
    else
        local v70 = require(game.ReplicatedStorage.Events).ClientCall("BlenderCommand", "PlaceOrder", {
            Recipe = v9[v6], 
            Count = v10
        });
        if not v70 then
            return;
        else
            require(game.ReplicatedStorage.ClientStatCache):Set("BlenderState", v70);
            v0.OpenProgressInfo();
            return;
        end;
    end;
end;
v0.StopOrder = function() --[[ Line: 533 ]] --[[ Name: StopOrder ]]
    -- upvalues: v0 (copy), v6 (ref)
    require(game.ReplicatedStorage.Events).ClientCall("BlenderCommand", "StopOrder");
    v0.CloseProgressInfo();
    v0.FocusRecipe(v6);
    v0.SetSelectedQuantity(1);
    require(game.ReplicatedStorage.ClientStatCache):Set("BlenderState", nil);
end;
v0.SpeedUpOrder = function() --[[ Line: 552 ]] --[[ Name: SpeedUpOrder ]]
    -- upvalues: v8 (ref), v0 (copy)
    if not v8 then
        return;
    else
        local v71 = require(game.ReplicatedStorage.ClientStatCache);
        local v72 = v71:Get("BlenderState");
        if not v72 then
            return;
        else
            local v73 = v71:Get("PlaytimeAtLoad");
            if not v73 then
                return;
            else
                local v74 = v71:Get("LoadTime");
                if not v74 then
                    return;
                else
                    local v75 = v71:Get("OfflineProgressTime") or 0;
                    local v76 = v73 + (require(game.ReplicatedStorage.OsTime)() - v74) + v75 - v72.StartTime;
                    local l_Count_1 = v72.Count;
                    local v78 = l_Count_1 * v8.Time;
                    local v79 = math.clamp(v76 / v78, 0, 1);
                    local _ = v78 - v76;
                    local v81 = math.ceil((l_Count_1 - math.floor(math.floor(v79 * l_Count_1) / v8.AutoCompletePerTicket) * v8.AutoCompletePerTicket) / v8.AutoCompletePerTicket);
                    if v81 <= 0 then
                        return;
                    else
                        local v82 = require(game.ReplicatedStorage.Gui.QuestionBox);
                        local v83 = "Complete blending for " .. v81 .. " Ticket";
                        if v81 > 1 then
                            v83 = v83 .. "s";
                        end;
                        v83 = v83 .. "?";
                        if not v82.Ask(v83) then
                            return;
                        else
                            require(game.ReplicatedStorage.Events).ClientCall("BlenderCommand", "SpeedUpOrder");
                            v0.CloseProgressInfo();
                            return;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
v0.Init = function(v84) --[[ Line: 644 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref), v0 (copy), v6 (ref), v7 (ref), v11 (ref), v10 (ref), v13 (ref)
    v1 = v84:WaitForChild("Blender");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
    local l_Box_0 = v1:WaitForChild("Box");
    v2 = l_Box_0:WaitForChild("RecipeInfo");
    v3 = l_Box_0:WaitForChild("RecipeProgress");
    v4 = l_Box_0:WaitForChild("QuantitySelect");
    v0.FocusRecipe(1);
    v0.SetSelectedQuantity(1);
    local function v97(v86, v87, v88) --[[ Line: 666 ]] --[[ Name: initArrow ]]
        -- upvalues: v0 (ref), v6 (ref)
        local _ = {};
        local l_ImageLabel_0 = v86:WaitForChild("ImageLabel");
        local l_Position_0 = l_ImageLabel_0.Position;
        local v92 = l_Position_0 + UDim2.new(v87 * 0.5, 0, 0, 0);
        local v93 = v88 or {};
        table.insert(v93, v86);
        local function v94() --[[ Line: 680 ]] --[[ Name: bpress ]]
            -- upvalues: l_ImageLabel_0 (copy), v92 (copy), l_Position_0 (copy), v0 (ref), v6 (ref), v87 (copy)
            l_ImageLabel_0.Position = v92;
            l_ImageLabel_0:TweenPosition(l_Position_0, "Out", "Quad", 0.25, true);
            v0.FocusRecipe(v6 + v87);
        end;
        for _, v96 in ipairs(v93) do
            v96.MouseButton1Click:connect(v94);
        end;
    end;
    v97(l_Box_0:WaitForChild("BackButton"), -1);
    v97(l_Box_0:WaitForChild("ForwardButton"), 1);
    v1.Box.SelectBox.SelectButton.MouseButton1Click:connect(function() --[[ Line: 706 ]]
        -- upvalues: v7 (ref), v0 (ref)
        if v7 then
            v0.OpenQuantitySelect();
        end;
    end);
    v4.CancelButton.MouseButton1Click:connect(function() --[[ Line: 716 ]]
        -- upvalues: v0 (ref)
        v0.CloseQuantitySelect();
    end);
    v4.PlusButton.MouseButton1Click:connect(function() --[[ Line: 722 ]]
        -- upvalues: v11 (ref), v0 (ref), v10 (ref)
        if not v11 then
            return;
        else
            v0.SetSelectedQuantity(v10 + 1);
            return;
        end;
    end);
    v4.MinusButton.MouseButton1Click:connect(function() --[[ Line: 730 ]]
        -- upvalues: v10 (ref), v0 (ref)
        if v10 <= 1 then
            return;
        else
            v0.SetSelectedQuantity(v10 - 1);
            return;
        end;
    end);
    v1.Box.CloseButton.MouseButton1Click:connect(function() --[[ Line: 740 ]]
        -- upvalues: v0 (ref)
        v0.Close();
    end);
    local function _(v98, v99) --[[ Line: 748 ]] --[[ Name: safeRegister ]]
        local v100 = -1;
        v98.MouseButton1Click:connect(function() --[[ Line: 751 ]]
            -- upvalues: v100 (ref), v99 (copy)
            local v101 = tick();
            if v101 - v100 < 0.2 then
                return;
            else
                v100 = v101;
                v99();
                return;
            end;
        end);
    end;
    local l_ConfirmButton_0 = v4.ConfirmButton;
    local function v104() --[[ Line: 766 ]]
        -- upvalues: v0 (ref)
        v0.PlaceOrder();
    end;
    local v105 = -1;
    local l_v104_0 = v104 --[[ copy: 6 -> 17 ]];
    do
        local l_v105_0 = v105;
        l_ConfirmButton_0.MouseButton1Click:connect(function() --[[ Line: 751 ]]
            -- upvalues: l_v105_0 (ref), l_v104_0 (copy)
            local v108 = tick();
            if v108 - l_v105_0 < 0.2 then
                return;
            else
                l_v105_0 = v108;
                l_v104_0();
                return;
            end;
        end);
    end;
    l_ConfirmButton_0 = v3.EndButton;
    v104 = function() --[[ Line: 775 ]]
        -- upvalues: v0 (ref)
        v0.StopOrder();
    end;
    v105 = -1;
    local l_v104_1 = v104 --[[ copy: 6 -> 18 ]];
    do
        local l_v105_1 = v105;
        l_ConfirmButton_0.MouseButton1Click:connect(function() --[[ Line: 751 ]]
            -- upvalues: l_v105_1 (ref), l_v104_1 (copy)
            local v111 = tick();
            if v111 - l_v105_1 < 0.2 then
                return;
            else
                l_v105_1 = v111;
                l_v104_1();
                return;
            end;
        end);
    end;
    l_ConfirmButton_0 = v3.TicketButton;
    v104 = function() --[[ Line: 780 ]]
        -- upvalues: v0 (ref)
        v0.SpeedUpOrder();
    end;
    v105 = -1;
    local l_v104_2 = v104 --[[ copy: 6 -> 19 ]];
    do
        local l_v105_2 = v105;
        l_ConfirmButton_0.MouseButton1Click:connect(function() --[[ Line: 751 ]]
            -- upvalues: l_v105_2 (ref), l_v104_2 (copy)
            local v114 = tick();
            if v114 - l_v105_2 < 0.2 then
                return;
            else
                l_v105_2 = v114;
                l_v104_2();
                return;
            end;
        end);
    end;
    v1.Visible = false;
    v0.CloseProgressInfo();
    v6 = -1;
    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        v104 = game:GetService("UserInputService");
        v105 = game:GetService("GuiService");
        local v115 = {
            v1.Box.RecipeProgress, 
            v1.Box.QuantitySelect, 
            v1.Box
        };
        local v116 = nil;
        do
            local l_v116_0 = v116;
            v13 = function() --[[ Line: 817 ]]
                -- upvalues: v115 (copy), l_v116_0 (ref), v105 (copy)
                local v118 = nil;
                for _, v120 in ipairs(v115) do
                    local l_Visible_0 = v120.Visible;
                    if l_Visible_0 then
                        local l_Parent_0 = v120.Parent;
                        while l_Parent_0 and l_Parent_0:IsA("GuiObject") do
                            if not l_Parent_0.Visible then
                                l_Visible_0 = false;
                                break;
                            else
                                l_Parent_0 = l_Parent_0.Parent;
                            end;
                        end;
                    end;
                    if l_Visible_0 then
                        v118 = v120;
                        break;
                    end;
                end;
                if l_v116_0 == v118 then
                    return;
                else
                    if l_v116_0 then
                        v105:RemoveSelectionGroup("Bender" .. l_v116_0.Name .. "Selectables");
                        l_v116_0.SelectionGroup = false;
                    end;
                    l_v116_0 = v118;
                    if not v118 then
                        return;
                    else
                        game.GamepadService:DisableGamepadCursor();
                        v105.GuiNavigationEnabled = true;
                        v105:AddSelectionParent("Bender" .. v118.Name .. "Selectables", v118);
                        v118.SelectionGroup = true;
                        v105:Select(v118);
                        return;
                    end;
                end;
            end;
            for _, v124 in ipairs(v115) do
                v124.Changed:Connect(function(v125) --[[ Line: 874 ]]
                    -- upvalues: v13 (ref)
                    if v125 ~= "Visible" then
                        return;
                    else
                        v13();
                        return;
                    end;
                end);
            end;
        end;
    end;
end;
return v0;