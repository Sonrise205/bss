local v0 = {};
local v1 = nil;
local v2 = nil;
v0.USE_COOLDOWN = 3600;
local v3 = {
    {
        Egg = "Basic", 
        Pool = "Basic Egg"
    }, 
    {
        Egg = "Silver", 
        Pool = "Silver Egg"
    }, 
    {
        Egg = "Gold", 
        Pool = "Gold Egg"
    }, 
    {
        Egg = "Diamond", 
        Pool = "Diamond Egg"
    }, 
    {
        Egg = "Mythic", 
        Pool = "Mythic Egg"
    }, 
    {
        Egg = "Star", 
        Pool = "Star Egg"
    }, 
    {
        Egg = "GiftedSilver", 
        Pool = "Gifted Silver Egg"
    }, 
    {
        Egg = "GiftedGold", 
        Pool = "Gifted Gold Egg"
    }, 
    {
        Egg = "GiftedDiamond", 
        Pool = "Gifted Diamond Egg"
    }, 
    {
        Egg = "GiftedMythic", 
        Pool = "Gifted Mythic Egg"
    }
};
v0.ToggleGui = function() --[[ Line: 48 ]] --[[ Name: ToggleGui ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        v0.HideGui();
        return;
    else
        v0.ShowGui();
        return;
    end;
end;
v0.ShowGui = function() --[[ Line: 56 ]] --[[ Name: ShowGui ]]
    -- upvalues: v2 (ref), v1 (ref), v0 (copy), v3 (copy)
    if v2 then
        return;
    elseif v1 then
        return;
    else
        local v4 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v4 then
            return;
        else
            local v5 = require(game.ReplicatedStorage.ScreenInfo);
            local v6 = v5.GetScreenGui();
            local v7 = require(game.ReplicatedStorage.CameraTools);
            v7.DisablePlayerMovement();
            local v8 = 0;
            local function v9() --[[ Line: 73 ]]
                -- upvalues: v8 (ref), v0 (ref)
                v8 = v8 + 1;
                print("called close callback ", v8);
                v0.HideGui();
            end;
            v7.EnableBlur("StickerPrinter", v9);
            v1 = script.StickerPrinterGui:Clone();
            v5.ResizeGui(v1);
            v1.Parent = v6:FindFirstChild("MiscPopUpFrame", true);
            local v10 = require(game.ReplicatedStorage.Gui.GamepadUtil);
            if v10.UseGamepadUI() then
                v10.DisableYMenuSelect();
                v10.EnableCursor(v1);
            end;
            if game:GetService("UserInputService").GamepadEnabled then
                game:GetService("ContextActionService"):BindAction("StickerPrinterGamepadClose", function(_, v12, _) --[[ Line: 100 ]]
                    -- upvalues: v1 (ref), v0 (ref)
                    if v12 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass;
                    elseif not v1 then
                        return Enum.ContextActionResult.Pass;
                    else
                        v0.HideGui();
                        return;
                    end;
                end, false, Enum.KeyCode.ButtonB);
            end;
            local v14 = require(script.StickerPrinterPools);
            local v15 = require(game.ReplicatedStorage.EggTypes);
            local v16 = require(game.ReplicatedStorage.Gui.GuiTile);
            local v17 = require(game.ReplicatedStorage.Stickers.StickerTypes);
            local v18 = require(game.ReplicatedStorage.Gui.StickerTile);
            local v19 = require(game.ReplicatedStorage.NumberCommas);
            local l_v1_FirstChild_0 = v1:FindFirstChild("EggSelectedImage", true);
            l_v1_FirstChild_0.ImageTransparency = 1;
            local l_v1_FirstChild_1 = v1:FindFirstChild("CloseButton", true);
            local l_v1_FirstChild_2 = v1:FindFirstChild("ButtonConfirm", true);
            l_v1_FirstChild_2.ButtonTop.BackgroundTransparency = 0.75;
            l_v1_FirstChild_2.ButtonTop.TextLabel.TextTransparency = 0.5;
            l_v1_FirstChild_2.ButtonTop.AutoButtonColor = false;
            local function _(v23, v24) --[[ Line: 130 ]] --[[ Name: assignButton ]]
                local v25 = false;
                v23.MouseButton1Click:Connect(function() --[[ Line: 132 ]]
                    -- upvalues: v25 (ref), v24 (copy)
                    if v25 then
                        return;
                    else
                        v25 = true;
                        v24();
                        wait(0.1);
                        v25 = false;
                        return;
                    end;
                end);
            end;
            local l_v1_FirstChild_3 = v1:FindFirstChild("ButtonCooldown", true);
            local v28 = require(game.ReplicatedStorage.Stickers.StickerPrinters);
            local v29, v30 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("StickerPrinter", v28.USE_COOLDOWN);
            if v29 then
                l_v1_FirstChild_3.Visible = false;
            else
                l_v1_FirstChild_3.Visible = true;
                local v31 = require(game.ReplicatedStorage.OsTime);
                local v32 = require(game.ReplicatedStorage.TimeString);
                local l_l_v1_FirstChild_3_FirstChild_0 = l_v1_FirstChild_3:FindFirstChild("TextLabel", true);
                local l_v31_0 = v31 --[[ copy: 23 -> 40 ]];
                local l_v32_0 = v32 --[[ copy: 24 -> 41 ]];
                local l_l_l_v1_FirstChild_3_FirstChild_0_0 = l_l_v1_FirstChild_3_FirstChild_0 --[[ copy: 25 -> 42 ]];
                local function _() --[[ Line: 161 ]] --[[ Name: updateCDText ]]
                    -- upvalues: l_v31_0 (copy), v30 (copy), v28 (copy), l_v1_FirstChild_3 (copy), l_v32_0 (copy), l_l_l_v1_FirstChild_3_FirstChild_0_0 (copy)
                    local v37 = l_v31_0() - v30;
                    local v38 = v28.USE_COOLDOWN - v37;
                    if v38 <= 0 then
                        l_v1_FirstChild_3.Visible = false;
                        return true;
                    else
                        v38 = math.max(1, v38);
                        l_l_l_v1_FirstChild_3_FirstChild_0_0.Text = l_v32_0(v38);
                        return false;
                    end;
                end;
                local v40 = v31() - v30;
                local v41 = v28.USE_COOLDOWN - v40;
                if v41 <= 0 then
                    l_v1_FirstChild_3.Visible = false;
                else
                    l_l_v1_FirstChild_3_FirstChild_0.Text = v32((math.max(1, v41)));
                end;
                local l_v31_1 = v31 --[[ copy: 23 -> 43 ]];
                local l_v32_1 = v32 --[[ copy: 24 -> 44 ]];
                local l_l_l_v1_FirstChild_3_FirstChild_0_1 = l_l_v1_FirstChild_3_FirstChild_0 --[[ copy: 25 -> 45 ]];
                task.spawn(function() --[[ Line: 187 ]]
                    -- upvalues: v1 (ref), l_v31_1 (copy), v30 (copy), v28 (copy), l_v1_FirstChild_3 (copy), l_v32_1 (copy), l_l_l_v1_FirstChild_3_FirstChild_0_1 (copy)
                    while true do
                        if wait(1) then
                            if not v1 then
                                return;
                            else
                                local v45 = l_v31_1() - v30;
                                local v46 = v28.USE_COOLDOWN - v45;
                                local v47;
                                if v46 <= 0 then
                                    l_v1_FirstChild_3.Visible = false;
                                    v47 = true;
                                else
                                    v46 = math.max(1, v46);
                                    l_l_l_v1_FirstChild_3_FirstChild_0_1.Text = l_v32_1(v46);
                                    v47 = false;
                                end;
                                if v47 then
                                    return;
                                end;
                            end;
                        else
                            return;
                        end;
                    end;
                end);
            end;
            local l_HideGui_0 = v28.HideGui;
            local v49 = false;
            local l_l_HideGui_0_0 = l_HideGui_0 --[[ copy: 23 -> 46 ]];
            do
                local l_v49_0 = v49;
                l_v1_FirstChild_1.MouseButton1Click:Connect(function() --[[ Line: 132 ]]
                    -- upvalues: l_v49_0 (ref), l_l_HideGui_0_0 (copy)
                    if l_v49_0 then
                        return;
                    else
                        l_v49_0 = true;
                        l_l_HideGui_0_0();
                        wait(0.1);
                        l_v49_0 = false;
                        return;
                    end;
                end);
            end;
            l_HideGui_0 = v1:FindFirstChild("PossibleStickersFrame", true);
            v49 = v1:FindFirstChild("OddsTxtLabel", true);
            local v52 = v49:Clone();
            v49:Destroy();
            local v53 = false;
            local v54 = nil;
            local v55 = nil;
            local function v84(v56, v57, v58) --[[ Line: 219 ]] --[[ Name: setEggSelected ]]
                -- upvalues: v55 (ref), v53 (ref), l_v1_FirstChild_0 (copy), l_v1_FirstChild_2 (copy), l_HideGui_0 (copy), v54 (ref), v17 (copy), v18 (copy), v52 (copy), v19 (copy)
                if v56 == v55 then
                    return;
                else
                    local v59 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    if not v59 then
                        return;
                    else
                        v53 = v56 ~= nil;
                        if v53 then
                            v53 = require(game.ReplicatedStorage.ItemPackages).PlayerHas(v57.Cost, v59);
                        end;
                        l_v1_FirstChild_0.ImageTransparency = v56 == nil and 1 or v53 and 0 or 0.5;
                        if v53 then
                            l_v1_FirstChild_2.ButtonTop.BackgroundTransparency = 0;
                            l_v1_FirstChild_2.ButtonTop.TextLabel.TextTransparency = 0;
                            l_v1_FirstChild_2.ButtonTop.AutoButtonColor = true;
                        else
                            l_v1_FirstChild_2.ButtonTop.BackgroundTransparency = 0.75;
                            l_v1_FirstChild_2.ButtonTop.TextLabel.TextTransparency = 0.5;
                            l_v1_FirstChild_2.ButtonTop.AutoButtonColor = false;
                        end;
                        for _, v61 in ipairs(l_HideGui_0:GetChildren()) do
                            if not v61:IsA("UIGridLayout") then
                                v61:Destroy();
                            end;
                        end;
                        v55 = v56;
                        v54 = v57;
                        l_v1_FirstChild_0.Image = v58.Icon;
                        local v62 = {};
                        for v63, v64 in pairs(v57.StickerPool) do
                            table.insert(v62, {
                                Odds = v64 / v57.TotalOdds, 
                                Type = v63
                            });
                        end;
                        table.sort(v62, function(v65, v66) --[[ Line: 279 ]]
                            return v65.Odds > v66.Odds;
                        end);
                        for _, v68 in ipairs(v62) do
                            local l_Odds_0 = v68.Odds;
                            local l_Type_0 = v68.Type;
                            local v71 = v17.Get(l_Type_0);
                            if not v71 then
                                warn("no sticker named ", l_Type_0);
                            end;
                            local v72 = v18.new();
                            v72:GrowOnHover();
                            v72:SetStickerType(l_Type_0);
                            local v73 = v52:Clone();
                            v73.Parent = v72.Overlay;
                            v73.Text = tostring(math.floor(l_Odds_0 * 1000000) / 10000) .. "%";
                            local _ = l_Odds_0 / v57.TotalOdds;
                            local v75 = math.floor(math.floor(1 / l_Odds_0 * 10000) / 10000 + 0.5);
                            local v76 = "(About 1 in " .. v19(v75) .. ")";
                            v72.Obj.Parent = l_HideGui_0;
                            local l_l_Type_0_0 = l_Type_0;
                            if v71.CosmeticType == "Sticker" then
                                l_l_Type_0_0 = l_l_Type_0_0 .. " Sticker";
                            end;
                            l_l_Type_0_0 = l_l_Type_0_0 .. "\n" .. v76;
                            local v78 = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v72.Obj, l_l_Type_0_0);
                            local v79 = nil;
                            do
                                local l_v79_0 = v79;
                                l_v79_0 = v72.Obj.Destroying:Connect(function() --[[ Line: 325 ]]
                                    -- upvalues: l_v79_0 (ref), v78 (copy)
                                    if not l_v79_0 then
                                        return;
                                    else
                                        l_v79_0:Disconnect();
                                        for _, v82 in v78 do
                                            v82:Disconnect();
                                        end;
                                        return;
                                    end;
                                end);
                            end;
                        end;
                        local l_AbsoluteContentSize_0 = l_HideGui_0.UIGridLayout.AbsoluteContentSize;
                        l_HideGui_0.CanvasSize = UDim2.new(0, l_AbsoluteContentSize_0.X, 0, l_AbsoluteContentSize_0.Y + 24);
                        return;
                    end;
                end;
            end;
            local l_ButtonTop_0 = l_v1_FirstChild_2.ButtonTop;
            local function v92() --[[ Line: 341 ]]
                -- upvalues: v55 (ref), v2 (ref), v53 (ref), v54 (ref)
                if not v55 then
                    return;
                elseif v2 then
                    return;
                elseif not v53 then
                    print("cant sent egg selected");
                    return;
                elseif require(game.ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).IsAnimating then
                    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("The Sticker Printer is currently printing. Please wait a few seconds and try again.");
                    return;
                else
                    local v86 = require(game.ReplicatedStorage.Stickers.StickerPrinters);
                    local v87, v88 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("StickerPrinter", v86.USE_COOLDOWN);
                    if not v87 then
                        local v89 = require(game.ReplicatedStorage.OsTime)() - v88;
                        v89 = math.max(1, v86.USE_COOLDOWN - v89);
                        local v90 = "You can only print 1 sticker per hour. (Cooldown remaining: " .. require(game.ReplicatedStorage.TimeString)(v89) .. ")";
                        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v90);
                        return;
                    else
                        local v91 = "Spend a " .. require(game.ReplicatedStorage.EggTypes).Get(v55).DisplayName .. " to receive a random Sticker?";
                        if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v91) then
                            return;
                        else
                            v2 = true;
                            require(game.ReplicatedStorage.Events).ClientCall("StickerPrinterActivate", v54.Name);
                            v86.HideGui();
                            return;
                        end;
                    end;
                end;
            end;
            local v93 = false;
            local l_v92_0 = v92 --[[ copy: 31 -> 47 ]];
            do
                local l_v93_0 = v93;
                l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 132 ]]
                    -- upvalues: l_v93_0 (ref), l_v92_0 (copy)
                    if l_v93_0 then
                        return;
                    else
                        l_v93_0 = true;
                        l_v92_0();
                        wait(0.1);
                        l_v93_0 = false;
                        return;
                    end;
                end);
            end;
            l_ButtonTop_0 = v1:FindFirstChild("EggsFrame", true);
            v92 = l_ButtonTop_0:FindFirstChild("GuiTile");
            v93 = v92.Size;
            v92:Destroy();
            local v96 = 0;
            local function v102(v97) --[[ Line: 409 ]] --[[ Name: pushEggButton ]]
                -- upvalues: v14 (copy), v16 (copy), v92 (copy), v15 (copy), v84 (copy), v93 (copy), l_ButtonTop_0 (copy), v4 (copy), v96 (ref)
                local v98 = v14.Get(v97.Pool);
                if not v98 then
                    return;
                else
                    local l_Cost_0 = v98.Cost;
                    local v100 = v16.new({
                        TileSize = v92.Size.X.Offset
                    });
                    v100:IsolateImage();
                    v100:GrowOnHover();
                    local v101 = v15.Get(v97.Egg);
                    v100:SetImage(v101.Icon);
                    v100:DoOnPress(function() --[[ Line: 427 ]]
                        -- upvalues: v84 (ref), v97 (copy), v98 (copy), v101 (copy)
                        v84(v97.Egg, v98, v101);
                    end);
                    v100.Obj.Size = v93;
                    v100.Image.Size = UDim2.new(0.9, 0, 0.9, 0);
                    v100.Obj.Parent = l_ButtonTop_0;
                    if not require(game.ReplicatedStorage.ItemPackages).PlayerHas(l_Cost_0, v4) then
                        v100.Image.ImageTransparency = 0.5;
                    end;
                    v96 = v96 + 1;
                    return;
                end;
            end;
            for _, v104 in ipairs(v3) do
                v102(v104);
            end;
            v1:FindFirstChild("NoEggsMessage", true).Visible = v96 <= 0;
            return;
        end;
    end;
end;
v0.HideGui = function() --[[ Line: 471 ]] --[[ Name: HideGui ]]
    -- upvalues: v1 (ref)
    if not v1 then
        return;
    else
        v1:Destroy();
        v1 = nil;
        local v105 = require(game.ReplicatedStorage.CameraTools);
        v105.EnablePlayerMovement();
        v105.DisableBlur("StickerPrinter");
        local v106 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v106.UseGamepadUI() then
            v106.EnableYMenuSelect();
            v106.DisableCursor();
        end;
        game:GetService("ContextActionService"):UnbindAction("StickerPrinterGamepadClose");
        return;
    end;
end;
local v107 = nil;
v0.InitListeners = function() --[[ Line: 501 ]] --[[ Name: InitListeners ]]
    -- upvalues: v107 (ref), v2 (ref)
    if v107 then
        return;
    else
        v107 = true;
        require(game.ReplicatedStorage.Events).ClientListen("StickerPrinterActivate", function(v108, v109, v110, v111) --[[ Line: 507 ]]
            -- upvalues: v2 (ref)
            v2 = nil;
            if v108 then
                require(game.ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).Animate(workspace.Toys:FindFirstChild("StickerPrinterModel", true), v109, v110, v111);
            end;
        end);
        require(game.ReplicatedStorage.Events).ClientListen("StickerPrinterOtherPlayerActivate", function(v112, v113, v114) --[[ Line: 516 ]]
            require(game.ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).Animate(workspace.Toys:FindFirstChild("StickerPrinterModel", true), v112, v113, v114);
        end);
        return;
    end;
end;
v0.IsOffCooldown = function(_) --[[ Line: 525 ]] --[[ Name: IsOffCooldown ]]

end;
return v0;