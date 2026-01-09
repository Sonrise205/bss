local v0 = {};
local _ = require(game.ReplicatedStorage.NumberCommas);
local v2 = nil;
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = nil;
local function _() --[[ Line: 38 ]] --[[ Name: makeSession ]]
    return {
        Item = nil, 
        ItemIndex = 1, 
        Amount = 1
    };
end;
v0.SetItem = function(v9) --[[ Line: 51 ]] --[[ Name: SetItem ]]
    -- upvalues: v7 (ref), v3 (ref), v5 (ref), v4 (ref)
    if not v7 then
        return false;
    else
        local v10 = require(game.ReplicatedStorage.EggTypes).Get(v9);
        if not v10 then
            return false;
        else
            if not v10.DonatableToWindShrine then
                print("Cannot donate " .. v9 .. " to Wind Shrine");
            end;
            local v11 = require(game.ReplicatedStorage.ClientStatCache):Get().Eggs[v9] or 0;
            v3.Image = v10.Icon;
            if v11 > 0 then
                v5:SetBounds(1, v11);
            else
                v5:SetBounds(0, v11);
            end;
            v5:SetValue(0);
            v4.Text = v10.DisplayName;
            v7.Item = v9;
            return;
        end;
    end;
end;
v0.InitToSession = function(_) --[[ Line: 108 ]] --[[ Name: InitToSession ]]

end;
v0.Confirm = function() --[[ Line: 113 ]] --[[ Name: Confirm ]]
    -- upvalues: v7 (ref)
    if not v7 then
        return;
    else
        local l_Item_0 = v7.Item;
        local l_Amount_0 = v7.Amount;
        return require(game.ReplicatedStorage.Events).ClientCall("WindShrineDonation", l_Item_0, l_Amount_0) or {
            "There was no message from the Wind Shrine", 
            "(Error: Please tell Onett what you donated)"
        };
    end;
end;
v0.Init = function(v15) --[[ Line: 149 ]] --[[ Name: Init ]]
    -- upvalues: v2 (ref), v3 (ref), v4 (ref), v7 (ref), v5 (ref), v6 (ref), v0 (copy)
    v2 = v15:WaitForChild("WindShrineGui");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v2);
    local l_Box_0 = v2:WaitForChild("Box");
    local l_ItemBox_0 = l_Box_0:WaitForChild("ItemBox");
    v3 = l_ItemBox_0:WaitForChild("ItemImage");
    v4 = l_ItemBox_0:WaitForChild("ItemName");
    v7 = {
        Item = nil, 
        ItemIndex = 1, 
        Amount = 1
    };
    local l_AmountBox_0 = l_Box_0:WaitForChild("AmountBox");
    v5 = require(game.ReplicatedStorage.Gui.NumberSelector).Make(l_AmountBox_0:WaitForChild("NumberBox"), l_AmountBox_0:WaitForChild("AddButton"), l_AmountBox_0:WaitForChild("SubtractButton"), 1, 0, 100000000000, function(v19) --[[ Line: 178 ]]
        -- upvalues: v7 (ref)
        if not v7 then
            return;
        else
            v7.Amount = v19;
            return;
        end;
    end);
    local v20 = require(game.ReplicatedStorage.EggTypes);
    v6 = {};
    for _, v22 in ipairs(v20:GetOrderedNames()) do
        if v20.Get(v22).DonatableToWindShrine then
            table.insert(v6, v22);
        end;
    end;
    v0.SetItem(v6[v7.ItemIndex]);
    local l_RightButton_0 = l_ItemBox_0:WaitForChild("RightButton");
    local v24 = require(game.ReplicatedStorage.ClientStatCache);
    local function _(v25) --[[ Line: 203 ]] --[[ Name: hasEggType ]]
        -- upvalues: v24 (copy)
        local v26 = v24:Get().Eggs[v25];
        local v27 = false;
        if v26 ~= nil then
            v27 = v26 > 0;
        end;
        return v27;
    end;
    local function v36(v29) --[[ Line: 215 ]] --[[ Name: shiftItem ]]
        -- upvalues: v7 (ref), v6 (ref), v24 (copy), v0 (ref)
        local l_ItemIndex_0 = v7.ItemIndex;
        local l_l_ItemIndex_0_0 = l_ItemIndex_0;
        local l_l_ItemIndex_0_1 = l_ItemIndex_0;
        repeat
            l_l_ItemIndex_0_0 = l_l_ItemIndex_0_0 + v29;
            l_l_ItemIndex_0_1 = 1 + (l_l_ItemIndex_0_0 - 1) % #v6;
            local v33 = v6[l_l_ItemIndex_0_1];
            local v34 = v24:Get().Eggs[v33];
            local v35 = false;
            if v34 ~= nil then
                v35 = v34 > 0;
            end;
        until v35 or l_l_ItemIndex_0_1 == l_ItemIndex_0;
        if l_l_ItemIndex_0_0 ~= l_ItemIndex_0 then
            v7.ItemIndex = l_l_ItemIndex_0_0;
            v0.SetItem(v6[l_l_ItemIndex_0_1]);
        end;
    end;
    l_RightButton_0.MouseButton1Click:Connect(function() --[[ Line: 255 ]]
        -- upvalues: v36 (copy)
        v36(1);
    end);
    l_ItemBox_0:WaitForChild("LeftButton").MouseButton1Click:Connect(function() --[[ Line: 263 ]]
        -- upvalues: v36 (copy)
        v36(-1);
    end);
    l_Box_0:WaitForChild("CancelButton").MouseButton1Click:Connect(function() --[[ Line: 279 ]]
        -- upvalues: v0 (ref)
        v0.Close();
        require(game.ReplicatedStorage.LocalCameraTools).Call("NPC", "IncrementDialogue", "You canceled the donation");
    end);
    local v37 = false;
    l_Box_0:WaitForChild("ConfirmButton").MouseButton1Click:Connect(function() --[[ Line: 290 ]]
        -- upvalues: v37 (ref), v0 (ref)
        if v37 then
            return;
        else
            v37 = true;
            local v38 = v0.Confirm();
            v0.Close();
            require(game.ReplicatedStorage.LocalCameraTools).Call("NPC", "IncrementDialogue", v38);
            v37 = false;
            return;
        end;
    end);
end;
v0.Open = function() --[[ Line: 311 ]] --[[ Name: Open ]]
    -- upvalues: v7 (ref), v0 (copy), v6 (ref), v2 (ref)
    v7 = {
        Item = nil, 
        ItemIndex = 1, 
        Amount = 1
    };
    v0.SetItem(v6[v7.ItemIndex]);
    v2.Visible = true;
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
    local l_UserInputService_0 = game:GetService("UserInputService");
    if l_UserInputService_0.GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("WindShrineGamepadCloseButton", function(_, v41, _) --[[ Line: 324 ]]
            -- upvalues: v2 (ref), v0 (ref)
            if v41 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            elseif not v2.Visible then
                return Enum.ContextActionResult.Pass;
            else
                v0.Close();
                require(game.ReplicatedStorage.LocalCameraTools).Call("NPC", "IncrementDialogue", "You canceled the donation");
                return;
            end;
        end, false, Enum.KeyCode.ButtonB);
        if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or not l_UserInputService_0.MouseEnabled then
            game.GamepadService:DisableGamepadCursor();
            local l_GuiService_0 = game:GetService("GuiService");
            l_GuiService_0.GuiNavigationEnabled = true;
            l_GuiService_0:AddSelectionParent("WindShrineSelection", v2);
            v2.SelectionGroup = true;
            l_GuiService_0:Select(v2);
        end;
    end;
end;
v0.Close = function() --[[ Line: 348 ]] --[[ Name: Close ]]
    -- upvalues: v2 (ref)
    if not v2.Visible then
        return;
    else
        v2.Visible = false;
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):UnbindAction("WindShrineGamepadCloseButton");
            local l_GuiService_1 = game:GetService("GuiService");
            l_GuiService_1:RemoveSelectionGroup("WindShrineSelection");
            l_GuiService_1.GuiNavigationEnabled = false;
            l_GuiService_1.SelectedObject = nil;
        end;
        return;
    end;
end;
return v0;