local v0 = {};
local v1 = require(game.ReplicatedStorage.Menus);
local v2 = require(game.ReplicatedStorage.ClientStatCache);
local v3 = require(game.ReplicatedStorage.Events);
local v4 = require(game.ReplicatedStorage.RobuxDeals);
local _ = game:GetService("GamePassService");
local v6 = require(game.ReplicatedStorage.ChinaPolicyService);
local v7 = v6:WaitForReady();
v7 = v6:IsActive();
local l_Value_0 = script:WaitForChild("Color").Value;
local l_Row_0 = script:WaitForChild("Row");
local v10 = {
    Default = script:WaitForChild("Row"), 
    Medium = script:WaitForChild("MediumRow"), 
    Large = script:WaitForChild("LargeRow"), 
    LargeNew = script.LargeRowNew, 
    ExtraLargeNew = script.ExtraLargeRowNew, 
    ReindeerPuppy = script.ReindeerPuppyRow, 
    ChooseAMythic = script.ChooseAMythicRow
};
local v11 = require(game.ReplicatedStorage.ScreenInfo);
for _, v13 in pairs(v10) do
    v11.ResizeGui(v13);
end;
local v14 = nil;
local v15 = false;
local v16 = false;
local function _() --[[ Line: 49 ]] --[[ Name: getTime ]]
    return workspace:GetServerTimeNow();
end;
v0.Create = function() --[[ Line: 67 ]] --[[ Name: Create ]]
    -- upvalues: v14 (ref), v1 (copy), l_Value_0 (copy), l_Row_0 (copy), v7 (ref), v2 (copy), v10 (copy), v11 (copy), v15 (ref), v3 (copy), v4 (copy), v0 (copy), v16 (ref)
    v14 = v1.Make("Shop", l_Value_0);
    v14.HasTab = true;
    v14.Decal = "rbxassetid://1436824376";
    v14.BackgroundTransparency = 0.2;
    v14.RowSize = l_Row_0.Size;
    local _ = l_Value_0:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    local l_PlaceType_0 = require(game.ReplicatedFirst.PlaceInfo).PlaceType;
    local function v46(v20) --[[ Line: 80 ]] --[[ Name: makeDealRow ]]
        -- upvalues: v7 (ref), l_PlaceType_0 (copy), v2 (ref), v10 (ref), v11 (ref), v15 (ref), v3 (ref)
        if v20.Hidden then
            return nil;
        elseif v20.Expiration and workspace:GetServerTimeNow() > v20.Expiration then
            return nil;
        elseif v20.StartTime and workspace:GetServerTimeNow() < v20.StartTime then
            return nil;
        elseif v20.Hide then
            return nil;
        elseif v20.NoChina and v7 then
            return nil;
        elseif v20.InvalidPlaceTypes and v20.InvalidPlaceTypes[l_PlaceType_0] then
            return nil;
        else
            local v21 = nil;
            if v20.ShowReqs then
                local v22 = v2:Get();
                if not require(game.ReplicatedStorage.StatReqs).Check(v22, v20.ShowReqs) then
                    return nil;
                end;
            end;
            if v20.Unique then
                local v23 = v2:Get("RobuxPurchases");
                if v23 then
                    local v24 = v23[v20.Name];
                    if v24 and v24 > 0 then
                        v21 = "(Already purchased)";
                    end;
                end;
            end;
            if v20.Limit then
                local v25 = v2:Get("RobuxPurchases");
                if v25 then
                    local v26 = v25[v20.Name];
                    if v26 and v20.Limit <= v26 then
                        v21 = "(Purchase limit exceeded)";
                    end;
                end;
            end;
            local v27 = v20.RowType or "Default";
            local v28 = v10[v27];
            if not v28 then
                v28 = script:FindFirstChild(v27);
                v11.ResizeGui(v28);
                v10[v27] = v28;
            end;
            v28 = v28:Clone();
            v28.Name = v20.Name .. " ShopRow";
            if v20.RowUpdateCall then
                v20.RowUpdateCall(v28, v2:Get());
            end;
            local l_Sale_0 = v20.Sale;
            local v30 = false;
            if l_Sale_0 then
                v30 = workspace:GetServerTimeNow() < l_Sale_0.Expiration;
            end;
            if not v20.ImmutableRow then
                local l_Icon_0 = v20.Icon;
                if type(l_Icon_0) == "function" then
                    l_Icon_0 = l_Icon_0(v2:Get());
                end;
                v28.Icon.Image = l_Icon_0;
                if v20.Expiration or v30 then
                    v28.PriceTag.BackgroundColor3 = Color3.fromRGB(180, 128, 11);
                    local v32 = nil;
                    if v20.RowType == "Large" or v20.RowType == "LargeNew" or v20.RowType == "ExtraLargeNew" then
                        v32 = script.RowColorChangeLarge:Clone();
                    else
                        v32 = script.RowColorChange:Clone();
                        v28.BackgroundColor3 = Color3.fromRGB(249, 246, 10);
                        v28.BuyButton.BackgroundColor3 = Color3.fromRGB(249, 246, 10);
                    end;
                    v32.Parent = v28;
                end;
                local l_DisplayName_0 = v20.DisplayName;
                if type(l_DisplayName_0) == "function" then
                    l_DisplayName_0 = l_DisplayName_0(v2:Get());
                end;
                if v30 then
                    l_DisplayName_0 = l_DisplayName_0 .. " (" .. math.floor(l_Sale_0.Discount * 100 + 0.5) .. "% Off)";
                end;
                if v20.ForceScaledTitle then
                    v28.Title.Text = l_DisplayName_0;
                    v28.Title.TextScaled = true;
                elseif string.len(l_DisplayName_0) > 18 then
                    v28.Title.Text = " " .. l_DisplayName_0 .. " ";
                    v28.Title.TextScaled = true;
                else
                    v28.Title.Text = l_DisplayName_0;
                    v28.Title.TextScaled = false;
                end;
                if v28:FindFirstChild("Subtitle") then
                    local l_Subtitle_0 = v20.Subtitle;
                    if l_Subtitle_0 and type(l_Subtitle_0) == "function" then
                        l_Subtitle_0 = l_Subtitle_0(v2:Get());
                    end;
                    v28.Subtitle.Text = l_Subtitle_0 or "";
                end;
                local l_Description_0 = v20.Description;
                if type(l_Description_0) == "function" then
                    l_Description_0 = l_Description_0(v2:Get());
                end;
                v28.Description.Text = l_Description_0;
                v28.Description.TextScaled = not v20.UnscaledText and string.len(l_Description_0) > 65;
                v28.Icon.Count.Text = v20.Count;
                local l_Cost_0 = v20.Cost;
                if v30 then
                    l_Cost_0 = math.floor(l_Cost_0 * (1 - l_Sale_0.Discount) + 0.5);
                end;
                v28.PriceTag.Text = l_Cost_0 .. "\238\128\130";
            end;
            if v20.RowType == "ReindeerPuppy" then
                local v37, v38 = v20.Description(v2:Get(), v21);
                v28.PackContainsBG.OtherItems1.Text = v37;
                v28.PackContainsBG.OtherItems2.Text = v37;
                if v38 then
                    local v39 = "(" .. v38 .. ". Offer ends Feb 14.)";
                    v28.Subtext.Text = v39;
                end;
            end;
            if not v21 then
                if not v20.ImmutableRow then
                    if v30 then
                        v28.Subtext.Text = l_Sale_0.Description;
                    else
                        local l_Subtext_0 = v20.Subtext;
                        if type(l_Subtext_0) == "function" then
                            l_Subtext_0 = l_Subtext_0(v2:Get());
                        end;
                        v28.Subtext.Text = l_Subtext_0;
                    end;
                    v28.Shadeout.BackgroundTransparency = 1;
                end;
                v28.BuyButton.AutoButtonColor = true;
                local function v45() --[[ Line: 359 ]] --[[ Name: pressBuyButton ]]
                    -- upvalues: v15 (ref), v20 (copy), v2 (ref), v3 (ref)
                    if v15 then
                        return;
                    else
                        v15 = true;
                        local _ = require(game.ReplicatedStorage.ItemPackages);
                        local v42 = true;
                        if v20.StatReqs then
                            local v43 = v2:Get();
                            v42 = not not v43 and require(game.ReplicatedStorage.StatTools).CheckReqs(v43, v20.StatReqs);
                            if not v42 then
                                local l_StatReqsMsg_0 = v20.StatReqsMsg;
                                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(l_StatReqsMsg_0);
                            end;
                        end;
                        if v42 then
                            v3.ClientCall("PlayerPurchase", v20.Name);
                        end;
                        wait(0.25);
                        v15 = false;
                        return;
                    end;
                end;
                if game:GetService("UserInputService").TouchEnabled then
                    v28.BuyButton.TouchTap:connect(v45);
                else
                    v28.BuyButton.MouseButton1Click:connect(v45);
                end;
            elseif not v20.ImmutableRow then
                v28.Subtext.Text = v21;
                v28.Shadeout.BackgroundTransparency = 0.6;
                v28.BuyButton.AutoButtonColor = false;
            else
                v28.Subtext.Text = v21;
                v28.Shadeout.BackgroundTransparency = 0.6;
                v28.BuyButton.AutoButtonColor = false;
            end;
            if not v20.ImmutableRow and v27 == "Default" and string.len(v28.Subtext.Text) >= 49 then
                v28.Subtext.TextScaled = true;
            end;
            return v28;
        end;
    end;
    local v47 = {};
    for _, v49 in pairs(v4) do
        v47[v49.Order] = v49;
    end;
    for _, v51 in ipairs(v47) do
        v14.AddRow(function() --[[ Line: 477 ]]
            -- upvalues: v46 (copy), v51 (copy)
            return (v46(v51));
        end);
    end;
    v2:OnRefresh(function() --[[ Line: 480 ]]
        -- upvalues: v0 (ref)
        v0.Update();
    end);
    if v16 then
        v14.Alert();
        v16 = false;
    end;
    return v14;
end;
v0.Update = function() --[[ Line: 509 ]] --[[ Name: Update ]]
    -- upvalues: v14 (ref), v16 (ref)
    if v14 and v16 then
        v14.Alert();
        v16 = false;
    end;
    if v14 and v14.IsOpen then
        v14.ConstructContent();
    end;
end;
v0.Alert = function() --[[ Line: 525 ]] --[[ Name: Alert ]]
    -- upvalues: v14 (ref), v16 (ref)
    if v14 then
        v14.Alert();
        return;
    else
        v16 = true;
        return;
    end;
end;
return v0;