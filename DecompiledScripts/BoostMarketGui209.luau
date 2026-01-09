local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.NumberCommas);
local v3 = require(game.ReplicatedStorage.TimeString);
local v4 = require(game.ReplicatedStorage.OsTime);
local v5 = {};
local v6 = false;
local v7 = 0;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = {};
local v15 = false;
v0.DeleteRows = function() --[[ Line: 40 ]] --[[ Name: DeleteRows ]]
    -- upvalues: v14 (ref)
    for _, v17 in ipairs(v14) do
        v17.Gui:Destroy();
    end;
    v14 = {};
end;
v0.InitToLoadingScreen = function() --[[ Line: 54 ]] --[[ Name: InitToLoadingScreen ]]

end;
v0.GetCooldownRemaining = function() --[[ Line: 60 ]] --[[ Name: GetCooldownRemaining ]]
    -- upvalues: v13 (ref), v4 (copy)
    if not v13 then
        error("cannot get cooldown remaining if no market");
        return nil;
    else
        local v18 = require(game.ReplicatedStorage.StatTools);
        local v19 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local v20 = "BMBuy" .. v13;
        local v21 = v18.GetLastCooldownTime(v19, v20) or 0;
        return 1800 - (v4() - v21);
    end;
end;
v0.UpdateBuyButtons = function(v22) --[[ Line: 85 ]] --[[ Name: UpdateBuyButtons ]]
    -- upvalues: v13 (ref), v0 (copy), v5 (copy), v14 (ref), v2 (copy), v15 (ref), v1 (copy)
    if not v13 then
        return nil;
    else
        if not v22 then
            v22 = v0.GetCooldownRemaining();
        end;
        local v23 = require(game.ReplicatedStorage.ItemPackages);
        local v24 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local v25 = v5[v13];
        local v26 = {};
        for v27, v28 in ipairs(v14) do
            local l_Boost_0 = v28.Boost;
            local v30 = nil;
            for _, v32 in ipairs(v25.Boosts) do
                if v32.Buff == l_Boost_0.Buff then
                    v28.Boost = v32;
                    v30 = v32;
                    break;
                end;
            end;
            do
                local l_v30_0 = v30;
                if l_v30_0 then
                    table.insert(v26, v28);
                    local l_Gui_0 = v28.Gui;
                    l_Gui_0.SoldLbl.Text = "Recently Sold: " .. v2(l_v30_0.Sales - 1);
                    local v35 = require(game.ReplicatedStorage.Buffs).Get(l_v30_0.Buff);
                    l_Gui_0.Icon.Image = v35.Icon;
                    local v36 = nil;
                    local v37 = nil;
                    if l_v30_0.Change > 0 then
                        v36 = "+" .. l_v30_0.Change;
                        v37 = Color3.fromRGB(24, 182, 43);
                    elseif l_v30_0.Change < 0 then
                        v36 = l_v30_0.Change;
                        v37 = Color3.fromRGB(195, 53, 61);
                    else
                        v36 = "-";
                        v37 = Color3.fromRGB(92, 91, 98);
                    end;
                    l_Gui_0.ChangeIconLbl.Text = v36;
                    l_Gui_0.ChangeIconLbl.TextColor3 = v37;
                    local v38 = math.max(1, 10 - (v27 - 1));
                    if v38 > 0 then
                        local v39 = v38 .. " Ticket";
                        if v38 > 1 then
                            v39 = v39 .. "s";
                        end;
                        l_Gui_0.BuyButton.Text = "Buy For " .. v39 .. " and " .. v2(l_v30_0.Cost) .. " Honey";
                    else
                        l_Gui_0.BuyButton.Text = "Buy For " .. v2(l_v30_0.Cost) .. " Honey";
                    end;
                    local v40 = {
                        Category = "Honey", 
                        Amount = l_v30_0.Cost
                    };
                    local v41 = {
                        Category = "Eggs", 
                        Type = "Ticket", 
                        Amount = v38
                    };
                    local function _() --[[ Line: 158 ]] --[[ Name: playerCanAfford ]]
                        -- upvalues: v23 (copy), v40 (copy), v24 (copy), v38 (copy), v41 (copy)
                        return v23.PlayerHas(v40, v24) and (v38 <= 0 or v23.PlayerHas(v41, v24));
                    end;
                    local l_BuyButton_0 = l_Gui_0.BuyButton;
                    l_BuyButton_0.MouseButton1Click:Connect(function() --[[ Line: 164 ]]
                        -- upvalues: v15 (ref), l_v30_0 (ref), v0 (ref), v23 (copy), v40 (copy), v24 (copy), v38 (copy), v41 (copy), v1 (ref), v13 (ref)
                        if v15 then
                            return;
                        else
                            v15 = true;
                            local _ = {
                                Category = "Honey", 
                                Amount = l_v30_0.Cost
                            };
                            if v0.GetCooldownRemaining() <= 0 and v23.PlayerHas(v40, v24) and (v38 <= 0 or v23.PlayerHas(v41, v24)) then
                                v1.ClientCall("BoostMarketEvent", {
                                    Action = "PurchaseBoost", 
                                    MarketName = v13, 
                                    Boost = l_v30_0.Buff
                                });
                                script.ChaChing:Play();
                            end;
                            wait(0.2);
                            v15 = false;
                            return;
                        end;
                    end);
                    if v22 <= 0 and v23.PlayerHas(v40, v24) and (v38 <= 0 or v23.PlayerHas(v41, v24)) then
                        l_BuyButton_0.BackgroundTransparency = 0;
                        l_BuyButton_0.BackgroundColor3 = Color3.fromRGB(94, 255, 128);
                        l_BuyButton_0.BorderColor3 = Color3.fromRGB(99, 185, 120);
                        l_BuyButton_0.TextTransparency = 0;
                        l_BuyButton_0.AutoButtonColor = true;
                    else
                        l_BuyButton_0.BackgroundTransparency = 0.5;
                        l_BuyButton_0.BackgroundColor3 = Color3.fromRGB(201, 39, 28);
                        l_BuyButton_0.BorderColor3 = Color3.fromRGB(110, 45, 39);
                        l_BuyButton_0.TextTransparency = 0.5;
                        l_BuyButton_0.AutoButtonColor = false;
                    end;
                else
                    v28.Gui:Destroy();
                end;
            end;
        end;
        return;
    end;
end;
v0.InitToMarket = function(v45) --[[ Line: 218 ]] --[[ Name: InitToMarket ]]
    -- upvalues: v13 (ref), v5 (copy), v0 (copy), v1 (copy), v11 (ref), v12 (ref), v9 (ref), v14 (ref)
    if v13 == v45 then
        return;
    else
        local v46 = v5[v45];
        v0.DeleteRows();
        if not v46 then
            v0.InitToLoadingScreen();
            v1.ClientCall("BoostMarketEvent", {
                Action = "FetchSummary", 
                MarketName = v45
            });
            return;
        else
            v13 = v45;
            local v47 = require(game.ReplicatedStorage.AgeString)(require(game.ReplicatedStorage.OsTime)() - v46.LastUpdateTime, true);
            v11.Text = "Last Updated:\n" .. (v47 == "Newborn" and ">1 Hour Ago" or v47 .. " Ago");
            local v48 = require(game.ReplicatedStorage.Buffs);
            local _ = require(game.ReplicatedStorage.ItemPackages);
            local _ = require(game.ReplicatedStorage.ClientStatCache):Get();
            for v51, v52 in ipairs(v46.Boosts) do
                local v53 = v12:Clone();
                v53.TitleLbl.Text = v51 .. ") " .. v52.Buff;
                v53.DescLbl.Text = v48.GetDesc(v52.Buff, nil, true);
                v53.Parent = v9;
                local v54 = {
                    Boost = v52, 
                    Gui = v53
                };
                table.insert(v14, v54);
            end;
            v0.Update();
            local l_Offset_0 = v12.Size.Y.Offset;
            local v56 = 0.05 * l_Offset_0;
            local v57 = #v14 * (l_Offset_0 + v56) + v56;
            for v58, v59 in ipairs(v14) do
                v59.Gui.Position = UDim2.new(v12.Position.X.Scale, 0, 0, v56 + (v58 - 1) * (l_Offset_0 + v56));
            end;
            v9.CanvasSize = UDim2.new(1, 0, 0, v57);
            return;
        end;
    end;
end;
v0.IsOpen = function() --[[ Line: 314 ]] --[[ Name: IsOpen ]]
    -- upvalues: v6 (ref)
    return v6;
end;
v0.Update = function() --[[ Line: 319 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy), v10 (ref), v3 (copy)
    local v60 = v0.GetCooldownRemaining();
    if v60 <= 0 then
        v10.Visible = false;
    else
        v10.Text = "(On Cooldown: " .. v3((math.floor(v60 + 0.5))) .. ")";
        v10.Visible = true;
    end;
    v0.UpdateBuyButtons(v60);
end;
v0.Open = function() --[[ Line: 336 ]] --[[ Name: Open ]]
    -- upvalues: v8 (ref), v6 (ref), v7 (ref), v0 (copy)
    v8.Visible = true;
    v6 = true;
    v7 = v7 + 1;
    local l_v7_0 = v7;
    spawn(function() --[[ Line: 343 ]]
        -- upvalues: l_v7_0 (copy), v7 (ref), v0 (ref)
        while true do
            if wait(1) then
                if l_v7_0 ~= v7 then
                    return;
                else
                    v0.Update();
                end;
            else
                return;
            end;
        end;
    end);
end;
v0.OpenMarket = function(v62) --[[ Line: 353 ]] --[[ Name: OpenMarket ]]
    -- upvalues: v6 (ref), v0 (copy)
    if v6 then
        return;
    else
        v0.InitToMarket(v62);
        v0.Open();
        return;
    end;
end;
v0.Close = function() --[[ Line: 363 ]] --[[ Name: Close ]]
    -- upvalues: v6 (ref), v8 (ref), v7 (ref), v13 (ref), v14 (ref)
    v6 = false;
    v8.Visible = false;
    v7 = v7 + 1;
    v13 = nil;
    for _, v64 in ipairs(v14) do
        v64.Gui:Destroy();
    end;
    v14 = {};
end;
v0.Init = function(v65) --[[ Line: 380 ]] --[[ Name: Init ]]
    -- upvalues: v8 (ref), v9 (ref), v10 (ref), v11 (ref), v12 (ref), v0 (copy), v5 (copy), v13 (ref), v1 (copy)
    v8 = v65:WaitForChild("BoostMarket");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v8);
    local l_Box_0 = v8:WaitForChild("Box");
    v9 = l_Box_0:WaitForChild("BoxBackground"):WaitForChild("ScrollingFrame");
    v9.ScrollingDirection = Enum.ScrollingDirection.Y;
    v10 = l_Box_0:WaitForChild("CooldownLbl");
    v11 = l_Box_0:WaitForChild("LastUpdateLbl");
    v12 = v9:WaitForChild("BuffRow");
    v12.Parent = nil;
    l_Box_0.CloseButton.MouseButton1Click:Connect(function() --[[ Line: 399 ]]
        -- upvalues: v0 (ref)
        v0.Close();
    end);
    local v69 = {
        UpdateSummary = function(v67) --[[ Line: 409 ]]
            -- upvalues: v5 (ref), v13 (ref), v0 (ref)
            v5[v67.MarketName] = v67.Summary;
            if v67.MarketName == v13 then
                v0.Update();
                return;
            else
                v0.InitToMarket(v67.MarketName);
                return;
            end;
        end, 
        RegisterPurchase = function(_) --[[ Line: 426 ]]
            -- upvalues: v0 (ref)
            v0.Update();
        end
    };
    v1.ClientListen("BoostMarketEvent", function(v70) --[[ Line: 436 ]]
        -- upvalues: v69 (copy)
        v69[v70.Action](v70);
    end);
end;
return v0;