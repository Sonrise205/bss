local v0 = {};
local v1 = require(game.ReplicatedStorage.Menus);
local _ = require(game.ReplicatedStorage.ClientStatCache);
local v3 = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.RobuxDeals);
local _ = game:GetService("GamePassService");
local v6 = require(game.ReplicatedStorage.ChinaPolicyService);
local v7 = v6:WaitForReady();
v7 = v6:IsActive();
local l_Value_0 = script:WaitForChild("Color").Value;
local l_Row_0 = script:WaitForChild("Row");
local v10 = {
    Default = script:WaitForChild("Row")
};
local v11 = require(game.ReplicatedStorage.ScreenInfo);
for _, v13 in pairs(v10) do
    v11.ResizeGui(v13);
end;
v11.ResizeGui(script.DescriptionRow);
local v14 = nil;
local v15 = false;
local l_XMAS_SORTED_LIST_25_0 = require(game.ReplicatedStorage.BundleTypes).XMAS_SORTED_LIST_25;
v0.Create = function() --[[ Line: 85 ]] --[[ Name: Create ]]
    -- upvalues: v14 (ref), v1 (copy), l_Value_0 (copy), l_Row_0 (copy), v10 (copy), v11 (copy), v15 (ref), v3 (copy), v0 (copy), l_XMAS_SORTED_LIST_25_0 (copy)
    v14 = v1.Make("BeesmasShop", l_Value_0);
    v14.Decal = "rbxassetid://1436824376";
    v14.BackgroundTransparency = 0.2;
    v14.RowSize = l_Row_0.Size;
    v14.OpenRightToLeft = true;
    v14.PreserveScrollPosition = true;
    local _ = l_Value_0:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    local v18 = require(game.ReplicatedStorage.BundleTypes);
    local v19 = require(game.ReplicatedStorage.ClientStatCache);
    local function v44(v20) --[[ Line: 106 ]] --[[ Name: makeBundleRow ]]
        -- upvalues: v19 (copy), v18 (copy), v10 (ref), v11 (ref), v15 (ref), v3 (ref), v0 (ref)
        local v21 = v19:Get();
        local v22 = v18.Get(v20);
        if not v22 then
            error("no bundle named " .. tostring(v20));
        end;
        local v23 = false;
        if v22:PlayerStatsLimitExceeded(v21) then
            v23 = true;
        elseif not v22:CanGiveToPlayerStats(v21) then
            v23 = true;
        end;
        local l_Default_0 = v10.Default;
        if not l_Default_0 then
            l_Default_0 = script:FindFirstChild("Default");
            v11.ResizeGui(l_Default_0);
            v10.Default = l_Default_0;
        end;
        l_Default_0 = l_Default_0:Clone();
        l_Default_0.Icon.Image = v22.Icon;
        local l_DisplayName_0 = v22.DisplayName;
        l_Default_0.Title.TextScaled = false;
        l_Default_0.Title.Text = l_DisplayName_0;
        l_Default_0.Title.TextScaled = not l_Default_0.Title.TextFits;
        local l_v22_Description_0 = v22:GetDescription(v21);
        l_Default_0.Description.TextScaled = false;
        l_Default_0.Description.Text = l_v22_Description_0;
        l_Default_0.Description.TextScaled = string.len(l_v22_Description_0) > 80;
        local v27 = require(game.ReplicatedStorage.NumberCommas);
        local l_Cost_0 = v22.Cost;
        local l_ProtoCost_0 = l_Default_0.CostFrame.ProtoCost;
        local v30 = require(game.ReplicatedStorage.EggTypes);
        local l_Position_0 = l_ProtoCost_0.Position;
        local v32 = {};
        for v33, v34 in ipairs(l_Cost_0) do
            local v35 = v30.Get(v34.Type);
            if not v35 then
                error("no eggtype type " .. v34.Type);
            end;
            local v36 = l_ProtoCost_0:Clone();
            v36.Image = v35.Icon;
            v36.TextLabel.Text = "x" .. v27(v34.Amount);
            v36.Position = l_Position_0 + UDim2.new((v33 - 1) * l_ProtoCost_0.Size.X.Scale * 1.1, 0, 0, 0);
            table.insert(v32, 1, v36);
        end;
        for _, v38 in ipairs(v32) do
            v38.Parent = l_Default_0.CostFrame;
        end;
        l_ProtoCost_0:Destroy();
        if not v23 then
            l_Default_0.Shadeout.BackgroundTransparency = 1;
            l_Default_0.BuyButton.AutoButtonColor = true;
            local function v43() --[[ Line: 206 ]] --[[ Name: buttonPress ]]
                -- upvalues: v15 (ref), v22 (copy), v20 (copy), v3 (ref), v0 (ref)
                if v15 then
                    return;
                else
                    v15 = true;
                    if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Purchase " .. v22.DisplayName .. "?") then
                        local v39 = {
                            Category = "Bundle", 
                            Type = v20, 
                            Amount = 1
                        };
                        local _ = require(game.ReplicatedStorage.ItemPackages);
                        local v41 = v3.ClientCall("ItemPackageEvent", "Purchase", v39);
                        local v42 = require(game.ReplicatedStorage.AlertBoxes);
                        if v41 then
                            script.ChaChing:Play();
                            v0.Update();
                        else
                            v42:Push("Can't afford " .. v22.DisplayName, nil, "Red", true, false);
                        end;
                    end;
                    wait(0.25);
                    v15 = false;
                    return;
                end;
            end;
            if game:GetService("UserInputService").TouchEnabled then
                l_Default_0.BuyButton.TouchTap:connect(v43);
            else
                l_Default_0.BuyButton.MouseButton1Click:connect(v43);
            end;
        else
            l_Default_0.Shadeout.BackgroundTransparency = 0.6;
            l_Default_0.BuyButton.AutoButtonColor = false;
        end;
        if string.len(l_Default_0.Subtext.Text) >= 49 then
            l_Default_0.Subtext.TextScaled = true;
        end;
        return l_Default_0;
    end;
    v14.AddRow(function() --[[ Line: 270 ]]
        return script.DescriptionRow:Clone();
    end);
    for _, v46 in ipairs(l_XMAS_SORTED_LIST_25_0) do
        v14.AddRow(function() --[[ Line: 273 ]]
            -- upvalues: v44 (copy), v46 (copy)
            return (v44(v46));
        end);
    end;
    v19:OnRefresh(function() --[[ Line: 276 ]]
        -- upvalues: v0 (ref)
        v0.Update();
    end);
    return v14;
end;
v0.Update = function() --[[ Line: 285 ]] --[[ Name: Update ]]
    -- upvalues: v14 (ref)
    if v14 and v14.IsOpen then
        v14.ConstructContent();
    end;
end;
v0.CreateTab = function() --[[ Line: 297 ]] --[[ Name: CreateTab ]]
    -- upvalues: v14 (ref), v11 (copy)
    if not v14 then
        error("no beesmas shop menu");
    end;
    local l_Frame_0 = v14.Frame;
    if not l_Frame_0 then
        error("beesmas shop menu has no frame");
    end;
    local v48 = script.BeesmasShopTab:Clone();
    v11.ResizeGui(v48);
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        v48.Visible = false;
    end;
    v48.Position = UDim2.new(0, -0.5 * v48.Size.X.Offset * 1.2, 0.5, 0);
    v48.Parent = l_Frame_0;
    v48.MouseButton1Click:Connect(function() --[[ Line: 322 ]]
        -- upvalues: v14 (ref)
        v14.Toggle();
    end);
    local l_Value_1 = game.ReplicatedStorage.Xmas2025Deadline.Value;
    spawn(function() --[[ Line: 331 ]]
        -- upvalues: l_Value_1 (copy), v48 (copy)
        local v50 = require(game.ReplicatedStorage.TimeString);
        while true do
            local v51 = os.time();
            local v52 = l_Value_1 - v51;
            if v52 > 0 then
                v48.Timer.Text = v50(v52, false);
                wait(1);
            else
                break;
            end;
        end;
        v48.Timer.Text = "";
    end);
end;
return v0;