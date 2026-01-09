local v0 = require(game.ReplicatedStorage.CameraTools);
local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("ControllerService");
local v3 = require(game.ReplicatedStorage.Events);
local v4 = require(game.ReplicatedStorage.ItemPackages);
local v5 = require(game.ReplicatedStorage.ClientStatCache);
local v6 = Color3.fromRGB(247, 255, 249);
local v7 = Color3.fromRGB(252, 34, 33);
local v8 = Color3.fromRGB(20, 255, 20);
local _ = Color3.fromRGB(27, 119, 43);
local _ = Color3.fromRGB(37, 114, 53);
local _ = Color3.fromRGB(201, 39, 28);
local _ = Color3.fromRGB(110, 45, 39);
local v13 = 1;
local v14 = 1;
local v15 = nil;
local v16 = nil;
local l_CFrameValue_0 = Instance.new("CFrameValue");
local v18 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local v19 = false;
local _ = {};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_ScreenGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local l_Shop_0 = l_ScreenGui_0:WaitForChild("Shop");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_Shop_0);
local _ = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local l_ActivateButton_0 = l_ScreenGui_0:WaitForChild("ActivateButton");
local l_IngredientIcons_0 = l_Shop_0:WaitForChild("ItemIngredients"):WaitForChild("IngredientIcons");
local l_AbsoluteSize_0 = l_IngredientIcons_0.AbsoluteSize;
local l_AbsoluteSize_1 = l_IngredientIcons_0:WaitForChild("Icon1").AbsoluteSize;
for v29 = 2, 7 do
    local v30 = l_IngredientIcons_0.Icon1:Clone();
    v30.Name = "Icon" .. v29;
    v30.Parent = l_IngredientIcons_0;
end;
local v31 = nil;
local l_Timer_0 = l_Shop_0:WaitForChild("Scroller"):WaitForChild("Timer");
local l_Clock_0 = l_Timer_0:WaitForChild("Clock");
local l_RestockLabel_0 = l_Timer_0:WaitForChild("RestockLabel");
local v35 = 0;
local v36 = 0;
local v37 = 0;
local function v47(v38, v39) --[[ Line: 90 ]] --[[ Name: setRestockTime ]]
    -- upvalues: l_RestockLabel_0 (copy), v35 (ref), v37 (ref), v36 (ref), l_Clock_0 (copy), l_Timer_0 (copy)
    if v39 and v39 ~= "Refreshes in:" then
        l_RestockLabel_0.Text = v39;
    end;
    if v38 and v35 ~= v38 then
        v35 = v38;
        local v40 = v38 - require(game.ReplicatedStorage.OsTime)();
        v37 = os.time() + v40;
        local v41 = v36 + 1;
        v36 = v41;
        local v42 = require(game.ReplicatedStorage.TimeString);
        local function _() --[[ Line: 113 ]] --[[ Name: updateClock ]]
            -- upvalues: v37 (ref), l_Clock_0 (ref), v42 (copy)
            local v43 = v37 - os.time();
            if v43 <= 0 then
                l_Clock_0.Text = "0 Seconds";
                return;
            else
                l_Clock_0.Text = v42(v43 + 1);
                return;
            end;
        end;
        local v45 = v37 - os.time();
        if v45 <= 0 then
            l_Clock_0.Text = "0 Seconds";
        else
            l_Clock_0.Text = v42(v45 + 1);
        end;
        spawn(function() --[[ Line: 126 ]]
            -- upvalues: v36 (ref), v41 (copy), v37 (ref), l_Clock_0 (ref), v42 (copy)
            while true do
                if wait(1) then
                    if v36 ~= v41 then
                        return;
                    else
                        local v46 = v37 - os.time();
                        if v46 <= 0 then
                            l_Clock_0.Text = "0 Seconds";
                        else
                            l_Clock_0.Text = v42(v46 + 1);
                        end;
                    end;
                else
                    return;
                end;
            end;
        end);
    end;
    l_Timer_0.Visible = v38 ~= nil;
end;
local v48 = false;
local v49 = {};
local v50 = {};
local function v53(v51, v52) --[[ Line: 154 ]] --[[ Name: enableIngredientMouseover ]]
    -- upvalues: v50 (copy), v49 (copy)
    v50[v51] = {
        Type = v52.Type, 
        Amount = v52.Amount
    };
    if not v49[v51] then
        v49[v51] = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v51, function() --[[ Line: 165 ]]
            -- upvalues: v50 (ref), v51 (copy)
            return " " .. require(game.ReplicatedStorage.EggTypes).Get(v50[v51].Type).DisplayName .. " ";
        end);
    end;
end;
local _ = function(v54) --[[ Line: 178 ]] --[[ Name: disableIngredientMouseover ]]
    -- upvalues: v49 (copy)
    local v55 = v49[v54];
    if not v55 then
        return;
    else
        for _, v57 in ipairs(v55) do
            v57:disconnect();
        end;
        v49[v54] = nil;
        return;
    end;
end;
l_Shop_0.Visible = false;
local l_LeftButton_0 = l_Shop_0.Scroller.LeftButton;
local l_RightButton_0 = l_Shop_0.Scroller.RightButton;
local l_Position_0 = l_LeftButton_0.ImageLabel.Position;
local l_Position_1 = l_RightButton_0.ImageLabel.Position;
local function v64(_) --[[ Line: 213 ]] --[[ Name: leftButtonPress ]]
    -- upvalues: v14 (ref), l_LeftButton_0 (copy), l_Position_0 (copy)
    v14 = v14 - 1;
    l_LeftButton_0.ImageLabel.Position = l_Position_0 + UDim2.new(-0.25, 0, 0, 0);
    l_LeftButton_0.ImageLabel:TweenPosition(l_Position_0, "Out", "Quad", 0.2, true);
end;
local function v66(_) --[[ Line: 222 ]] --[[ Name: rightButtonPress ]]
    -- upvalues: v14 (ref), l_RightButton_0 (copy), l_Position_1 (copy)
    v14 = v14 + 1;
    l_RightButton_0.ImageLabel.Position = l_Position_1 + UDim2.new(0.25, 0, 0, 0);
    l_RightButton_0.ImageLabel:TweenPosition(l_Position_1, "Out", "Quad", 0.2, true);
end;
l_LeftButton_0.MouseButton1Click:Connect(v64);
l_RightButton_0.MouseButton1Click:Connect(v66);
local v67 = false;
local function _(v68) --[[ Line: 243 ]] --[[ Name: itemCFrame ]]
    return CFrame.new(v68.View.WorldPosition, v68.Position);
end;
local function _(v70) --[[ Line: 248 ]] --[[ Name: itemToPack ]]
    local l_Value_0 = v70.ItemType.Value;
    local v72 = {
        Category = v70.ItemCategory.Value, 
        Type = l_Value_0
    };
    local l_ItemAmount_0 = v70:FindFirstChild("ItemAmount");
    if l_ItemAmount_0 ~= nil then
        v72.Amount = l_ItemAmount_0.Value;
    end;
    return v72;
end;
local function v134(v75) --[[ Line: 260 ]] --[[ Name: updateMenuToItem ]]
    -- upvalues: l_Shop_0 (copy), v4 (copy), v5 (copy), l_AbsoluteSize_0 (copy), l_AbsoluteSize_1 (copy), v49 (copy), v53 (copy), v48 (ref), v67 (ref), v47 (copy), v7 (copy), l_ScreenGui_0 (copy), v6 (copy), v8 (copy)
    local l_ItemInfo_0 = l_Shop_0.ItemInfo;
    local l_Value_1 = v75.ItemType.Value;
    local v78 = {
        Category = v75.ItemCategory.Value, 
        Type = l_Value_1
    };
    local l_ItemAmount_1 = v75:FindFirstChild("ItemAmount");
    if l_ItemAmount_1 ~= nil then
        v78.Amount = l_ItemAmount_1.Value;
    end;
    local l_v78_0 = v78;
    l_Value_1 = v4.Title(l_v78_0);
    local v81 = v5:Get();
    v78, l_ItemAmount_1 = v4.CanPurchase(l_v78_0, v81);
    l_v78_0.Promo = true;
    local v82 = v4.Description(l_v78_0);
    l_v78_0.Promo = nil;
    local v83 = true;
    local v84 = v4.PurchaseRequirements(l_v78_0);
    if v84 then
        local v85 = require(game.ReplicatedStorage.StatReqs);
        v83 = v85.Check(v81, v84);
        local v86 = v85.Desc(v84) .. " to Unlock";
        local v87 = v85.ProgressDescription(v81, v84);
        if v87 then
            v86 = v86 .. " " .. v87;
        end;
        l_Shop_0.Requirements.Text = v86;
    end;
    l_Shop_0.Requirements.Visible = not v83;
    local v88 = v4.GetCost(l_v78_0, v81);
    local v89 = nil;
    local l_ItemIngredients_0 = l_Shop_0.ItemIngredients;
    local l_BuyButton_0 = l_Shop_0.Scroller.BuyButton;
    local v92 = nil;
    local l_GuiService_0 = game:GetService("GuiService");
    v92 = if not not require(game.ReplicatedStorage.TestingConsts).GAMEPAD or l_GuiService_0:IsTenFootInterface() then l_BuyButton_0.GamepadTextLbl else l_BuyButton_0;
    if v88 then
        if v88[1] then
            local v94 = nil;
            local v95 = {};
            for _, v97 in ipairs(v88) do
                if v97.Category == "Honey" then
                    v94 = v97;
                else
                    table.insert(v95, v97);
                end;
            end;
            v89 = if v94 then v4.NumericDescription(v94) else "Craftable Item";
            l_ItemIngredients_0.Visible = true;
            local l_IngredientIcons_1 = l_ItemIngredients_0.IngredientIcons;
            local v99 = #v95;
            if v99 > 0 then
                local v100 = 0.08 - (v99 - 1) * 0.008571428571428572;
                local v101 = l_AbsoluteSize_0.X * v100;
                local v102 = v99 * (l_AbsoluteSize_1.X + v101);
                local v103 = l_AbsoluteSize_1.Y + v101;
                if l_AbsoluteSize_0.X < v102 then
                    local v104 = l_AbsoluteSize_0.X / v102;
                    v102 = v102 * v104;
                    v103 = v103 * v104;
                    v101 = v101 * v104;
                end;
                local v105 = v102 / l_IngredientIcons_1.AbsoluteSize.X;
                local v106 = v103 / l_IngredientIcons_1.AbsoluteSize.Y;
                v101 = v101 / l_IngredientIcons_1.AbsoluteSize.X;
                local v107 = UDim2.new(v105 / v99, 0, v106, 0);
                local v108 = 0.5 - v105 / 2;
                local l_Scale_0 = v107.X.Scale;
                local v110 = 0.5 - v106 / 2;
                for v111 = 1, v99 do
                    local l_l_IngredientIcons_1_FirstChild_0 = l_IngredientIcons_1:FindFirstChild("Icon" .. v111);
                    l_l_IngredientIcons_1_FirstChild_0.Size = v107;
                    l_l_IngredientIcons_1_FirstChild_0.Position = UDim2.new(v108, 0, v110, 0);
                    v108 = v108 + l_Scale_0;
                end;
            end;
            for v113 = 1, 7 do
                local l_l_IngredientIcons_1_FirstChild_1 = l_IngredientIcons_1:FindFirstChild("Icon" .. v113);
                if v99 < v113 then
                    local v115 = v49[l_l_IngredientIcons_1_FirstChild_1];
                    if v115 then
                        for _, v117 in ipairs(v115) do
                            v117:disconnect();
                        end;
                        v49[l_l_IngredientIcons_1_FirstChild_1] = nil;
                    end;
                    l_l_IngredientIcons_1_FirstChild_1.Visible = false;
                else
                    l_l_IngredientIcons_1_FirstChild_1.Visible = true;
                    local v118 = v95[v113];
                    l_l_IngredientIcons_1_FirstChild_1.Image = v4.Icon(v118, v81);
                    l_l_IngredientIcons_1_FirstChild_1.AmountLabel.Text = "x" .. v118.Amount;
                    v53(l_l_IngredientIcons_1_FirstChild_1, v118);
                    if not v4.PlayerHas(v118, v81) then
                        l_l_IngredientIcons_1_FirstChild_1.AmountLabel.TextColor3 = Color3.fromRGB(255, 10, 10);
                    else
                        l_l_IngredientIcons_1_FirstChild_1.AmountLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
                    end;
                end;
            end;
        else
            l_ItemIngredients_0.Visible = false;
            v89 = v4.NumericDescription(v88) or "error";
            if v88.Discount then
                v89 = v89 .. " (" .. math.floor(v88.Discount * 100 + 0.5) .. "% Off)";
            end;
        end;
    else
        l_ItemIngredients_0.Visible = false;
        v78 = false;
        v89 = "Not For Sale";
        v92.Text = "Not For Sale";
    end;
    if v48 and not l_ItemIngredients_0.Visible then
        local l_IngredientIcons_2 = l_ItemIngredients_0.IngredientIcons;
        for v120 = 1, 7 do
            local l_l_IngredientIcons_2_FirstChild_0 = l_IngredientIcons_2:FindFirstChild("Icon" .. v120);
            local v122 = v49[l_l_IngredientIcons_2_FirstChild_0];
            if v122 then
                for _, v124 in ipairs(v122) do
                    v124:disconnect();
                end;
                v49[l_l_IngredientIcons_2_FirstChild_0] = nil;
            end;
        end;
    end;
    v48 = l_ItemIngredients_0.Visible;
    local v125 = false;
    if v75:FindFirstChild("HideCost") then
        v125 = true;
        v89 = "???";
        l_ItemIngredients_0.Visible = false;
    end;
    l_ItemInfo_0.ItemName.Text = l_Value_1;
    l_ItemInfo_0.ItemName.TextScaled = string.len(l_Value_1) > 12;
    l_ItemInfo_0.ItemCost.Text = v89;
    l_ItemInfo_0.ItemDescription.Text = v82;
    l_ItemInfo_0.ItemDescription.TextScaled = false;
    l_ItemInfo_0.ItemDescription.TextScaled = not l_ItemInfo_0.ItemDescription.TextFits;
    local v126 = v4.CanGive(l_v78_0, v81);
    l_BuyButton_0.Transparency = 0;
    v92.TextScaled = false;
    equippable = false;
    v67 = false;
    local v127, v128 = v4.PurchaseExpiration(l_v78_0, v81);
    v47(v127, v128);
    if v126 then
        if not v83 then
            l_ItemInfo_0.ItemCost.TextColor3 = v7;
            v92.Text = "Locked";
            l_BuyButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorRed").Value;
            l_BuyButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorRed").Value;
            v67 = false;
            return;
        elseif v78 then
            local v129 = v88 ~= nil;
            local v130 = true;
            if v129 then
                if v88[1] then
                    v129 = true;
                    for _, v132 in ipairs(v88) do
                        if not v4.PlayerHas(v132, v81) then
                            if v132.Category == "Honey" then
                                v130 = false;
                            end;
                            v129 = false;
                            break;
                        end;
                    end;
                else
                    v129 = v4.PlayerHas(v88, v81);
                    if v88.Category == "Honey" then
                        v130 = v129;
                    end;
                end;
            end;
            if v129 then
                if v125 then
                    l_ItemInfo_0.ItemCost.TextColor3 = if v130 then v6 else v7;
                elseif v130 then
                    if v88.Discount then
                        l_ItemInfo_0.ItemCost.TextColor3 = v8;
                    else
                        l_ItemInfo_0.ItemCost.TextColor3 = v6;
                    end;
                else
                    l_ItemInfo_0.ItemCost.TextColor3 = v7;
                end;
                if v88[1] then
                    v92.Text = "Craft Item";
                else
                    v92.Text = "Buy for " .. v89;
                end;
                v92.TextScaled = v92.Text:len() >= 18;
                l_BuyButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorGreen").Value;
                l_BuyButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorGreen").Value;
                v67 = true;
                return;
            else
                l_ItemInfo_0.ItemCost.TextColor3 = if v130 then v6 else v7;
                v92.Text = "Can't afford";
                l_BuyButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorRed").Value;
                l_BuyButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorRed").Value;
                v67 = false;
                return;
            end;
        else
            l_ItemInfo_0.ItemCost.TextColor3 = v6;
            v92.Text = l_ItemAmount_1 or "Not For Sale";
            l_BuyButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorRed").Value;
            l_BuyButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorRed").Value;
            v67 = false;
            return;
        end;
    else
        local v133 = v4.Equippable(l_v78_0);
        if v88 and v88.Discount then
            l_ItemInfo_0.ItemCost.TextColor3 = v8;
        else
            l_ItemInfo_0.ItemCost.TextColor3 = v6;
        end;
        v67 = false;
        if v133 then
            l_BuyButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorGreen").Value;
            l_BuyButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorGreen").Value;
            if v4.PlayerHasEquipped(l_v78_0, v81) then
                l_BuyButton_0.Transparency = 0.5;
                v92.Text = "Equipped";
                equippable = false;
                return;
            else
                v92.Text = "Equip";
                equippable = true;
                return;
            end;
        else
            l_BuyButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorRed").Value;
            l_BuyButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorRed").Value;
            v92.Text = "Purchased";
            equippable = false;
            return;
        end;
    end;
end;
local v135 = false;
local v136 = false;
local function v144(_) --[[ Line: 692 ]] --[[ Name: buyButtonPress ]]
    -- upvalues: v136 (ref), v135 (ref), v15 (ref), v16 (ref), v13 (ref), v67 (ref), v3 (copy), v4 (copy), v5 (copy), l_Shop_0 (copy), v134 (copy)
    if v136 or v135 then
        return;
    elseif v15 == nil or v16 == nil then
        v135 = true;
        wait(0.08);
        v135 = false;
        return;
    else
        local _ = game.Players.LocalPlayer;
        local v139 = v16[v13];
        if v139 == nil then
            v135 = true;
            wait(0.25);
            v135 = false;
            return;
        else
            local l_Value_2 = v139.ItemType.Value;
            local v141 = {
                Category = v139.ItemCategory.Value, 
                Type = l_Value_2
            };
            local l_ItemAmount_2 = v139:FindFirstChild("ItemAmount");
            if l_ItemAmount_2 ~= nil then
                v141.Amount = l_ItemAmount_2.Value;
            end;
            local l_v141_0 = v141;
            if not v67 then
                if equippable and v3.ClientCall("ItemPackageEvent", "Equip", l_v141_0) then
                    l_v141_0.Mute = false;
                    v4.Equip(l_v141_0, v5:Get());
                end;
                v135 = true;
                wait(0.25);
                v135 = false;
                return;
            else
                l_Shop_0.Scroller.BuyButton.Transparency = 0.5;
                v136 = true;
                l_Value_2 = v3.ClientCall("ItemPackageEvent", "Purchase", l_v141_0);
                v136 = false;
                if l_Value_2 then
                    v5:Update();
                    script.ChaChing:Play();
                    v134(v139);
                else
                    l_Shop_0.Scroller.BuyButton.Transparency = 0;
                end;
                v135 = true;
                wait(0.25);
                v135 = false;
                return;
            end;
        end;
    end;
end;
l_Shop_0.Scroller.BuyButton.MouseButton1Click:Connect(v144);
script:WaitForChild("Init").OnInvoke = function(v145, _) --[[ Line: 790 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_LocalPlayer_0 (ref), v15 (ref), l_Shop_0 (copy), v19 (ref), v16 (ref), l_CFrameValue_0 (copy), v0 (copy), v13 (ref), v14 (ref), v134 (copy), l_ActivateButton_0 (copy), l_ScreenGui_0 (copy), l_LeftButton_0 (copy), l_Position_0 (copy), l_RightButton_0 (copy), l_Position_1 (copy), v144 (copy), v31 (ref)
    l_LocalPlayer_0 = v145;
    v15 = script.ActiveShop.Value;
    if v15 == nil then
        return "Default";
    else
        l_Shop_0.Visible = true;
        v19 = false;
        local l_Children_0 = v15.Items:GetChildren();
        local v148 = #l_Children_0;
        v16 = {};
        for v149 = 1, v148 do
            for _, v151 in ipairs(l_Children_0) do
                if v151:WaitForChild("Order").Value == v149 then
                    table.insert(v16, v151);
                    break;
                end;
            end;
        end;
        local v152 = v148 > 1;
        l_Shop_0.Scroller.LeftButton.Visible = v152;
        l_Shop_0.Scroller.RightButton.Visible = v152;
        local l_l_CFrameValue_0_0 = l_CFrameValue_0;
        local v154 = v16[1];
        l_l_CFrameValue_0_0.Value = CFrame.new(v154.View.WorldPosition, v154.Position);
        v0.CameraType = "Scriptable";
        v13 = 1;
        v14 = 1;
        v134(v16[1]);
        l_ActivateButton_0.TextBox.Text = "Leave Shop";
        l_ActivateButton_0.BackgroundColor3 = l_ScreenGui_0:FindFirstChild("BoxColorRed").Value;
        l_ActivateButton_0.BorderColor3 = l_ScreenGui_0:FindFirstChild("BorderColorRed").Value;
        require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
        v154 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
        if v154 then
            v154:Hide();
        end;
        local l_UserInputService_0 = game:GetService("UserInputService");
        local l_GuiService_1 = game:GetService("GuiService");
        if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or l_GuiService_1:IsTenFootInterface() then
            l_Shop_0.Scroller.BuyButton.GamepadIcon.Image = l_UserInputService_0:GetImageForKeyCode(Enum.KeyCode.ButtonA);
            l_Shop_0.Scroller.BuyButton.GamepadIcon.Visible = true;
            l_Shop_0.Scroller.BuyButton.GamepadTextLbl.Visible = true;
            l_Shop_0.Scroller.DPadLeftIcon.Visible = false;
            l_Shop_0.Scroller.DPadRightIcon.Visible = false;
        else
            l_Shop_0.Scroller.BuyButton.GamepadIcon.Visible = false;
            l_Shop_0.Scroller.BuyButton.GamepadTextLbl.Visible = false;
            l_Shop_0.Scroller.DPadLeftIcon.Visible = false;
            l_Shop_0.Scroller.DPadRightIcon.Visible = false;
        end;
        if l_UserInputService_0.GamepadEnabled then
            local l_ContextActionService_0 = game:GetService("ContextActionService");
            l_ContextActionService_0:BindAction("ShopGamepadLeftButton", function(_, v159, _) --[[ Line: 877 ]]
                -- upvalues: l_Shop_0 (ref), v14 (ref), l_LeftButton_0 (ref), l_Position_0 (ref)
                if not l_Shop_0.Visible then
                    return Enum.ContextActionResult.Pass;
                else
                    if v159 == Enum.UserInputState.Begin then
                        v14 = v14 - 1;
                        l_LeftButton_0.ImageLabel.Position = l_Position_0 + UDim2.new(-0.25, 0, 0, 0);
                        l_LeftButton_0.ImageLabel:TweenPosition(l_Position_0, "Out", "Quad", 0.2, true);
                    end;
                    return;
                end;
            end, false, Enum.KeyCode.DPadLeft);
            l_ContextActionService_0:BindAction("ShopGamepadRightButton", function(_, v162, _) --[[ Line: 889 ]]
                -- upvalues: l_Shop_0 (ref), v14 (ref), l_RightButton_0 (ref), l_Position_1 (ref)
                if not l_Shop_0.Visible then
                    return Enum.ContextActionResult.Pass;
                else
                    if v162 == Enum.UserInputState.Begin then
                        v14 = v14 + 1;
                        l_RightButton_0.ImageLabel.Position = l_Position_1 + UDim2.new(0.25, 0, 0, 0);
                        l_RightButton_0.ImageLabel:TweenPosition(l_Position_1, "Out", "Quad", 0.2, true);
                    end;
                    return;
                end;
            end, false, Enum.KeyCode.DPadRight);
            l_ContextActionService_0:BindAction("ShopGamepadBuyButton", function(_, v165, v166) --[[ Line: 900 ]]
                -- upvalues: l_Shop_0 (ref), v144 (ref)
                if not l_Shop_0.Visible then
                    return Enum.ContextActionResult.Pass;
                else
                    if v165 == Enum.UserInputState.Begin then
                        v144(v166);
                    end;
                    return;
                end;
            end, false, Enum.KeyCode.ButtonA);
            l_ContextActionService_0:BindAction("ShopGamepadExitButton", function(_, v168, _) --[[ Line: 911 ]]
                -- upvalues: l_Shop_0 (ref), v19 (ref)
                if not l_Shop_0.Visible then
                    return Enum.ContextActionResult.Pass;
                elseif v168 == Enum.UserInputState.Begin then
                    v19 = true;
                    return;
                else
                    return Enum.ContextActionResult.Pass;
                end;
            end, false, Enum.KeyCode.ButtonB);
            local v170 = os.clock();
            local v171 = 0;
            local v172 = 0;
            do
                local l_v171_0, l_v172_0 = v171, v172;
                v31 = l_UserInputService_0.InputChanged:Connect(function(v175, _) --[[ Line: 938 ]]
                    -- upvalues: v170 (copy), l_v171_0 (ref), l_v172_0 (ref), v14 (ref), l_LeftButton_0 (ref), l_Position_0 (ref), l_RightButton_0 (ref), l_Position_1 (ref)
                    if v175.UserInputType ~= Enum.UserInputType.Gamepad1 then
                        return;
                    elseif v175.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                        return;
                    else
                        local l_GuiService_2 = game:GetService("GuiService");
                        if l_GuiService_2.GuiNavigationEnabled and l_GuiService_2.SelectedObject ~= nil then
                            return;
                        elseif game.GamepadService.GamepadCursorEnabled then
                            return;
                        else
                            local v178 = os.clock();
                            if v178 - v170 < 0.25 then
                                return;
                            elseif v178 - l_v171_0 < 0.01 then
                                return;
                            else
                                l_v171_0 = v178;
                                local l_X_0 = v175.Position.X;
                                if math.abs(l_X_0) < 0.5 then
                                    l_v172_0 = 0;
                                    return;
                                else
                                    local v180 = math.sign(l_X_0);
                                    if v180 == l_v172_0 then
                                        return;
                                    else
                                        l_v172_0 = v180;
                                        if v180 < 0 then
                                            v14 = v14 - 1;
                                            l_LeftButton_0.ImageLabel.Position = l_Position_0 + UDim2.new(-0.25, 0, 0, 0);
                                            l_LeftButton_0.ImageLabel:TweenPosition(l_Position_0, "Out", "Quad", 0.2, true);
                                            return;
                                        else
                                            v14 = v14 + 1;
                                            l_RightButton_0.ImageLabel.Position = l_Position_1 + UDim2.new(0.25, 0, 0, 0);
                                            l_RightButton_0.ImageLabel:TweenPosition(l_Position_1, "Out", "Quad", 0.2, true);
                                            return;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end);
            end;
        end;
        return;
    end;
end;
local v181 = nil;
script:WaitForChild("Update").OnInvoke = function(v182, _) --[[ Line: 995 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v19 (ref), v16 (ref), l_LocalPlayer_0 (ref), v14 (ref), v13 (ref), v181 (ref), l_TweenService_0 (copy), l_CFrameValue_0 (copy), v18 (copy), v134 (copy), v0 (copy)
    if v19 or not v16 then
        script.ActiveShop.Value = nil;
        return "Default";
    else
        local l_Value_3 = script.ActiveShop.Value;
        if l_Value_3 == nil then
            return "Default";
        elseif require(game.ReplicatedStorage.Activatables).GetTarget() ~= l_Value_3 then
            script.ActiveShop.Value = nil;
            return "Default";
        else
            l_LocalPlayer_0 = v182;
            if v16 then
                v14 = math.floor((v14 - 1) % #v16) + 1;
                if v14 ~= v13 then
                    v13 = v14;
                    local v185 = v16[v13];
                    local v186 = CFrame.new(v185.View.WorldPosition, v185.Position);
                    v181 = l_TweenService_0:Create(l_CFrameValue_0, v18, {
                        Value = v186
                    });
                    v181:Play();
                end;
                v134(v16[v13]);
            end;
            v0.CFrame = l_CFrameValue_0.Value;
            return;
        end;
    end;
end;
local function v193(v187, _) --[[ Line: 1050 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_Shop_0 (copy), v181 (ref), v31 (ref)
    l_Shop_0.Visible = false;
    local l_Character_0 = v187.Character;
    if l_Character_0 ~= nil then
        local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            l_Humanoid_0:ChangeState(Enum.HumanoidStateType.PlatformStanding);
        end;
    end;
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
    if v181 ~= nil then
        v181:Cancel();
        v181 = nil;
    end;
    if v31 then
        v31:Disconnect();
        v31 = nil;
    end;
    local v191 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v191 then
        v191:Reveal();
    end;
    if game:GetService("UserInputService").GamepadEnabled then
        local l_ContextActionService_1 = game:GetService("ContextActionService");
        l_ContextActionService_1:UnbindAction("ShopGamepadRightButton");
        l_ContextActionService_1:UnbindAction("ShopGamepadLeftButton");
        l_ContextActionService_1:UnbindAction("ShopGamepadBuyButton");
        l_ContextActionService_1:UnbindAction("ShopGamepadExitButton");
    end;
end;
script.Close.OnInvoke = v193;