local v0 = {};
v0.__index = v0;
v0.Singleton = nil;
local v1 = require(game.ReplicatedStorage.ScreenInfo);
v1.ResizeGui(script.CapacityBar);
v1.ResizeGui(script.InboxDesc);
v1.ResizeGui(script.PermanentDesc);
v1.ResizeGui(script.SubStorageButtons);
local _ = {
    "Case", 
    "Storage", 
    "Permanents", 
    "Inbox"
};
local v3 = {};
v0.new = function(v4, v5, v6) --[[ Line: 23 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v7 = {
        MenuName = v4, 
        Menu = nil, 
        MenuType = v5, 
        BeequipInspector = nil, 
        RowSet = nil, 
        CapacityMeter = nil, 
        Parent = nil, 
        Children = nil
    };
    setmetatable(v7, v0);
    v7.RowSet = require(script.Parent.BeequipRowSet).new(v6, v7, v5);
    if not v6 then
        if v5 then
            if v5 == "Case" then
                v7.RowSet:AssignCaseFetcher();
            elseif v5 == "Storage" then
                v7.RowSet:AssignStorageFetcher();
            elseif v5 == "Permanents" then
                v7.RowSet:AssignPermanentsFetcher();
            elseif v5 == "Inbox" then
                v7.RowSet:AssignInboxFetcher();
            end;
        else
            v7.RowSet:AssignCaseFetcher();
        end;
    end;
    require(game.ReplicatedStorage.ClientStatCache):OnRefresh(function() --[[ Line: 74 ]]
        -- upvalues: v7 (copy)
        v7:Update();
    end);
    v0.Singleton = v7;
    v3[v4] = v7;
    v7.BeequipInspector = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipInspector).new(v5);
    return v7;
end;
v0.OpenSingleton = function() --[[ Line: 95 ]] --[[ Name: OpenSingleton ]]
    -- upvalues: v0 (copy)
    local l_Singleton_0 = v0.Singleton;
    if not l_Singleton_0 then
        return;
    else
        l_Singleton_0.Menu:Open();
        return;
    end;
end;
v0.UpdateSingleton = function() --[[ Line: 105 ]] --[[ Name: UpdateSingleton ]]
    -- upvalues: v0 (copy)
    local l_Singleton_1 = v0.Singleton;
    if not l_Singleton_1 then
        return;
    else
        l_Singleton_1:Update();
        return;
    end;
end;
v0.UpdateCapacityMeter = function(v10) --[[ Line: 115 ]] --[[ Name: UpdateCapacityMeter ]]
    local l_CapacityMeter_0 = v10.CapacityMeter;
    if not l_CapacityMeter_0 then
        return;
    else
        local l_BeequipInfo_0, v13 = v10.RowSet:GetBeequipInfo();
        local v14 = #l_BeequipInfo_0;
        l_CapacityMeter_0.NumberLabel.Text = v14 .. " / " .. tostring(v13);
        l_CapacityMeter_0.ButtonUpgrade.Visible = v10.MenuName == "Beequip Storage";
        return;
    end;
end;
v0.CreateMenu = function(v15, v16) --[[ Line: 130 ]] --[[ Name: CreateMenu ]]
    -- upvalues: v0 (copy)
    local v17 = require(game.ReplicatedStorage.Menus);
    local v18 = Color3.fromRGB(137, 211, 178);
    v15.Menu = v17.Make(v15.MenuName, v18);
    local l_Menu_0 = v15.Menu;
    l_Menu_0.DisplayName = v15.MenuName;
    l_Menu_0.RowsUnsized = true;
    l_Menu_0.HasTab = v16;
    l_Menu_0.Decal = script:WaitForChild("Icon").Texture;
    l_Menu_0.BackgroundTransparency = 0;
    l_Menu_0.PreserverScrollPosition = true;
    l_Menu_0.BlockMouse = true;
    if v15.MenuType == "Case" then
        local v20 = require(game.ReplicatedStorage.Beequips.BeequipHiveView);
        table.insert(l_Menu_0.OnOpen, function() --[[ Line: 152 ]]
            -- upvalues: v20 (copy)
            v20.Init();
            v20.SetVisible(true);
        end);
        table.insert(l_Menu_0.OnClose, function() --[[ Line: 157 ]]
            -- upvalues: v20 (copy)
            v20.SetVisible(false);
        end);
    end;
    l_Menu_0.AddChild(v15.BeequipInspector.Menu);
    l_Menu_0.AddRow(function() --[[ Line: 168 ]]
        -- upvalues: v15 (copy)
        return {
            TitleBar = {
                Color = Color3.fromRGB(138, 255, 201), 
                Name = v15.MenuName
            }
        };
    end);
    if v15.MenuName == "Beequip Storage" then
        l_Menu_0.AddRow(function() --[[ Line: 177 ]]
            -- upvalues: v15 (copy), v0 (ref)
            local v21 = script.SubStorageButtons:Clone();
            v15.AlertLabel = v21["ButtonBeequip Inbox"].ButtonTop.AlertLabel;
            v15:UpdateInboxAlert();
            local function _(v22) --[[ Line: 185 ]] --[[ Name: assignButton ]]
                -- upvalues: v21 (copy), v0 (ref)
                local l_v21_FirstChild_0 = v21:FindFirstChild("Button" .. v22);
                local v24 = false;
                l_v21_FirstChild_0.ButtonTop.MouseButton1Click:Connect(function() --[[ Line: 188 ]]
                    -- upvalues: v24 (ref), v0 (ref), v22 (copy)
                    if v24 then
                        return;
                    else
                        v24 = true;
                        v0.GetByName(v22):Open();
                        wait(0.1);
                        v24 = false;
                        return;
                    end;
                end);
            end;
            local l_v21_FirstChild_1 = v21:FindFirstChild("ButtonBeequip Inbox");
            local v27 = false;
            local l_MouseButton1Click_0 = l_v21_FirstChild_1.ButtonTop.MouseButton1Click;
            local v29 = "Beequip Inbox";
            local l_v29_0 = v29 --[[ copy: 7 -> 8 ]];
            do
                local l_v27_0 = v27;
                l_MouseButton1Click_0:Connect(function() --[[ Line: 188 ]]
                    -- upvalues: l_v27_0 (ref), v0 (ref), l_v29_0 (copy)
                    if l_v27_0 then
                        return;
                    else
                        l_v27_0 = true;
                        v0.GetByName(l_v29_0):Open();
                        wait(0.1);
                        l_v27_0 = false;
                        return;
                    end;
                end);
            end;
            l_v21_FirstChild_1 = v21:FindFirstChild("ButtonPermanent Beequips");
            v27 = false;
            l_MouseButton1Click_0 = l_v21_FirstChild_1.ButtonTop.MouseButton1Click;
            v29 = "Permanent Beequips";
            l_MouseButton1Click_0:Connect(function() --[[ Line: 188 ]]
                -- upvalues: v27 (ref), v0 (ref), v29 (copy)
                if v27 then
                    return;
                else
                    v27 = true;
                    v0.GetByName(v29):Open();
                    wait(0.1);
                    v27 = false;
                    return;
                end;
            end);
            return v21;
        end);
    end;
    if v15.MenuName == "Beequip Inbox" then
        l_Menu_0.AddRow(function() --[[ Line: 228 ]]
            return script.InboxDesc:Clone();
        end);
    end;
    if v15.MenuName == "Permanent Beequips" then
        l_Menu_0.AddRow(function() --[[ Line: 236 ]]
            return script.PermanentDesc:Clone();
        end);
    else
        l_Menu_0.AddRow(function() --[[ Line: 243 ]]
            -- upvalues: v15 (copy)
            local v32 = script.CapacityBar:Clone();
            v15.CapacityMeter = v32;
            if v15.MenuName == "Beequip Storage" then
                v15.CapacityMeter.ButtonUpgrade.ButtonTop.MouseButton1Click:Connect(function() --[[ Line: 249 ]]
                    -- upvalues: v15 (ref)
                    local v33 = require(game.ReplicatedStorage.Gui.BeequipMenus);
                    local _, v35 = v15.RowSet:GetBeequipInfo();
                    if v33.MAX_STORAGE_SLOTS <= v35 then
                        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You've already unlocked the maximum storage size.");
                        return;
                    else
                        local v36 = v35 - v33.START_STORAGE_SLOTS;
                        local v37 = (math.floor(v36 / v33.STORAGE_SLOT_UPGRADE_INTERVAL) + 1) * v33.STORAGE_SLOT_UPGRADE_INTERVAL;
                        local v38 = v37 - v36;
                        local v39 = {
                            Category = "Eggs", 
                            Type = "BeequipStorageSlot", 
                            Amount = v38
                        };
                        local v40 = require(game.ReplicatedStorage.ItemPackages);
                        local v41 = require(game.ReplicatedStorage.ClientStatCache).Get();
                        local v42 = v40.GetCost(v39, v41);
                        if not v42 then
                            warn("max storage slots exceeded");
                            return;
                        else
                            local l_Amount_0 = v42.Amount;
                            local v44 = require(game.ReplicatedStorage.NumberCommas);
                            v37 = v37 + v33.START_STORAGE_SLOTS;
                            if not v40.PlayerHas(v42, v41) then
                                local v45 = "You need " .. v44(l_Amount_0) .. " Tickets to expand storage to " .. v37 .. " slots.";
                                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v45);
                                return;
                            else
                                local v46 = "Expand storage to " .. v37 .. " slots for " .. v44(l_Amount_0) .. " Tickets?";
                                if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v46) then
                                    return;
                                else
                                    local v47 = {
                                        Category = "Eggs", 
                                        Type = "BeequipStorageSlot", 
                                        Amount = v38
                                    };
                                    if not require(game.ReplicatedStorage.Events).ClientCall("ItemPackageEvent", "Purchase", v47) then
                                        print("was unable to buy slots");
                                        return;
                                    else
                                        v15:Update();
                                        return;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end);
            end;
            v15:UpdateCapacityMeter();
            return v32;
        end);
    end;
    l_Menu_0.AddRow(function() --[[ Line: 342 ]]
        -- upvalues: v15 (copy), l_Menu_0 (copy)
        local v48 = v15.RowSet:FetchGuiObject(l_Menu_0.Frame);
        v15.RowSet:Update();
        return v48;
    end);
    l_Menu_0.DoOnClose(function() --[[ Line: 348 ]]
        -- upvalues: v15 (copy)
        v15.CapacityMeter = nil;
        v15.AlertLabel = nil;
        v15.RowSet:DereferenceGuis();
    end);
    return l_Menu_0;
end;
v0.AddChild = function(v49, v50) --[[ Line: 358 ]] --[[ Name: AddChild ]]
    if not v49.Children then
        v49.Children = {};
    end;
    table.insert(v49.Children, v50);
    v50.Parent = v49;
    if v49.Menu and v50.Menu then
        v49.Menu.AddChild(v50.Menu);
    end;
end;
v0.Toggle = function(v51) --[[ Line: 372 ]] --[[ Name: Toggle ]]
    v51.Menu.Toggle();
end;
v0.Open = function(v52) --[[ Line: 378 ]] --[[ Name: Open ]]
    v52.Menu.Open();
end;
v0.UpdateInboxAlert = function(v53) --[[ Line: 384 ]] --[[ Name: UpdateInboxAlert ]]
    if not v53.AlertLabel then
        return;
    else
        local v54 = #require(game.ReplicatedStorage.ClientStatCache):Get().Beequips.Inbox > 0;
        v53.AlertLabel.Visible = v54;
        return;
    end;
end;
v0.Update = function(v55) --[[ Line: 394 ]] --[[ Name: Update ]]
    v55.RowSet:Update();
    v55:UpdateCapacityMeter();
    if v55.BeequipInspector then
        v55.BeequipInspector:Update();
    end;
    v55:UpdateInboxAlert();
    if v55.Children then
        for _, v57 in ipairs(v55.Children) do
            v57:Update();
        end;
    end;
end;
v0.GetByName = function(v58) --[[ Line: 420 ]] --[[ Name: GetByName ]]
    -- upvalues: v3 (copy)
    return v3[v58];
end;
v0.UpdateAll = function() --[[ Line: 424 ]] --[[ Name: UpdateAll ]]
    -- upvalues: v3 (copy)
    for _, v60 in pairs(v3) do
        if not v60.Parent then
            v60:Update();
        end;
    end;
end;
return v0;