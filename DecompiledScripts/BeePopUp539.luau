local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.BeeTypes);
local v3 = require(game.ReplicatedStorage.ScreenInfo);
local l_BeePopUp_0 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("BeePopUp");
local l_DescBackground_0 = l_BeePopUp_0.DescBackground;
local l_Action_0 = l_BeePopUp_0.Action;
local v7 = {
    Frame = l_BeePopUp_0.BackgroundColor3, 
    DescBackground = l_DescBackground_0.BackgroundColor3, 
    Action = l_Action_0.BackgroundColor3
};
v3.ResizeGui(l_BeePopUp_0);
local l_TextSize_0 = l_BeePopUp_0.TypeName.TextSize;
local l_Size_0 = l_BeePopUp_0.Size;
local v10 = l_Size_0:lerp(UDim2.new(), 0.98);
local l_Size_1 = l_BeePopUp_0.Discovered.Size;
local v12 = l_Size_1:lerp(UDim2.new(), 0.9);
local l_Size_2 = l_BeePopUp_0.Thumbnail.Size;
local v14 = l_Size_2:lerp(UDim2.new(), 0.75);
local l_Position_0 = l_BeePopUp_0.Thumbnail.Position;
local v16 = l_Position_0:lerp(UDim2.new(0.5, 0, 1, 0), 0.5);
l_BeePopUp_0.Visible = false;
local v17 = false;
local v18 = nil;
local v19 = nil;
local v20 = -1;
local v21 = 0;
local v22 = false;
local function v30(v23, v24) --[[ Line: 61 ]] --[[ Name: setToType ]]
    -- upvalues: v2 (copy), v22 (ref), l_BeePopUp_0 (copy), l_TextSize_0 (copy)
    local l_v2_Type_0 = v2:GetType(v23);
    local v26 = v23 .. " Bee!";
    v22 = -1;
    if v24 == true then
        v22 = 1.5;
    end;
    if l_v2_Type_0.Rarity == "Epic" then
        v26 = v26 .. "!";
    elseif l_v2_Type_0.Rarity == "Legendary" or l_v2_Type_0.Rarity == "Event" then
        v26 = v26 .. "!!";
        if not v24 then
            v22 = 0.5;
        end;
    elseif l_v2_Type_0.Rarity == "Mythic" then
        v26 = v26 .. "!!!";
        v22 = 1.5;
    end;
    if v24 then
        v26 = "\226\173\144 Gifted " .. v26 .. " \226\173\144";
        script.GiftedSong:Play();
    else
        local l_script_FirstChild_0 = script:FindFirstChild(l_v2_Type_0.Rarity .. "Song");
        if l_script_FirstChild_0 then
            l_script_FirstChild_0:Play();
        end;
    end;
    l_BeePopUp_0.TypeName.Text = v26;
    if string.len(v26) >= 28 then
        l_BeePopUp_0.TypeName.TextScaled = false;
        l_BeePopUp_0.TypeName.TextSize = math.floor(l_TextSize_0 * 0.75 + 0.5);
        l_BeePopUp_0.TypeName.TextXAlignment = Enum.TextXAlignment.Center;
    else
        l_BeePopUp_0.TypeName.TextScaled = true;
        l_BeePopUp_0.TypeName.TextSize = l_TextSize_0;
        l_BeePopUp_0.TypeName.TextXAlignment = Enum.TextXAlignment.Left;
    end;
    l_BeePopUp_0.TypeName.TextColor3 = l_v2_Type_0.RarityColor3;
    l_BeePopUp_0.DescBackground.Description.Text = l_v2_Type_0.Description;
    if v24 then
        l_BeePopUp_0.Thumbnail.Image = l_v2_Type_0.GiftedThumbnail;
    else
        l_BeePopUp_0.Thumbnail.Image = l_v2_Type_0.Thumbnail;
    end;
    local l_ColorAndRarity_0 = l_BeePopUp_0:FindFirstChild("ColorAndRarity");
    l_ColorAndRarity_0.BackgroundColor3 = l_v2_Type_0.ColorType3;
    l_ColorAndRarity_0.BorderColor3 = l_v2_Type_0.ColorType3:lerp(Color3.new(), 0.5);
    l_ColorAndRarity_0.TextColor3 = l_v2_Type_0.RarityColor3;
    local l_Rarity_0 = l_v2_Type_0.Rarity;
    if l_v2_Type_0.ColorType ~= "None" then
        l_Rarity_0 = l_v2_Type_0.ColorType .. " " .. l_Rarity_0;
    else
        l_ColorAndRarity_0.BackgroundColor3 = l_v2_Type_0.ColorType3:lerp(Color3.new(), 0.2);
    end;
    l_ColorAndRarity_0.Text = l_Rarity_0;
end;
local v31 = false;
local v32 = "RoyalJelly";
local v33 = {};
local function v36() --[[ Line: 166 ]] --[[ Name: cancelMutationAnimation ]]
    -- upvalues: v33 (ref)
    if v33 then
        for _, v35 in ipairs(v33) do
            v35:Cancel();
            v35:Destroy();
        end;
        v33 = nil;
    end;
end;
local function v44(v37) --[[ Line: 178 ]] --[[ Name: animateMutation ]]
    -- upvalues: v36 (copy)
    v36();
    local l_TweenService_0 = game:GetService("TweenService");
    local v39 = {};
    local v40 = UDim2.new(0.25, 0, 0.538, 0);
    local v41 = UDim2.new(-0.224, 0, 0.538, 0);
    v37.Position = v40;
    table.insert(v39, (l_TweenService_0:Create(v37, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false), {
        Position = v41
    })));
    v37.Rotation = -5;
    table.insert(v39, (l_TweenService_0:Create(v37, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 5
    })));
    for _, v43 in ipairs(v39) do
        v43:Play();
    end;
end;
v0.Show = function(v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55) --[[ Line: 218 ]] --[[ Name: Show ]]
    -- upvalues: v20 (ref), v21 (ref), v17 (ref), v30 (copy), l_BeePopUp_0 (copy), l_Size_0 (copy), l_Size_1 (copy), l_Size_2 (copy), v10 (copy), v12 (copy), v14 (copy), v16 (copy), l_Position_0 (copy), v18 (ref), v19 (ref), v32 (ref), v31 (ref), v22 (ref), v1 (copy), v7 (copy), v44 (copy), v0 (copy)
    v20 = v20 + 1;
    v21 = tick();
    v17 = true;
    v30(v45, v49);
    l_BeePopUp_0.Discovered.Visible = v46;
    l_BeePopUp_0.Visible = true;
    if v47 then
        l_BeePopUp_0.Action.Text = " Your " .. v47 .. " Bee transformed into a... ";
        l_BeePopUp_0.Action.TextSize = 16;
    elseif v55 then
        l_BeePopUp_0.Action.Text = " ";
        l_BeePopUp_0.Action.TextSize = 22;
    else
        l_BeePopUp_0.Action.Text = " You hatched a... ";
        l_BeePopUp_0.Action.TextSize = 22;
    end;
    if v48 then
        l_BeePopUp_0.Size = l_Size_0;
        l_BeePopUp_0.Discovered.Size = l_Size_1;
        l_BeePopUp_0.Thumbnail.Size = l_Size_2;
    else
        l_BeePopUp_0.Size = v10;
        l_BeePopUp_0:TweenSize(l_Size_0, "Out", "Back", 0.35, true);
        l_BeePopUp_0.Discovered.Size = v12;
        l_BeePopUp_0.Discovered:TweenSize(l_Size_1, "Out", "Bounce", 1.2, true);
        l_BeePopUp_0.Thumbnail.Size = v14;
        l_BeePopUp_0.Thumbnail.Position = v16;
        l_BeePopUp_0.Thumbnail:TweenSizeAndPosition(l_Size_2, l_Position_0, "Out", "Elastic", 2.5, true);
    end;
    if v50 then
        v18 = v51;
        v19 = v52;
        local v56 = v53 or "RoyalJelly";
        if v56 ~= v32 then
            v32 = v56;
            local v57 = require(game.ReplicatedStorage.EggTypes);
            l_BeePopUp_0.JellyReroll.ImageLabel.Image = v57.Get(v32).Icon or "rbxassetid://1471882621";
        end;
        if not v31 then
            v31 = true;
            local v58 = false;
            do
                local l_v58_0 = v58;
                l_BeePopUp_0.JellyReroll.MouseButton1Click:connect(function() --[[ Line: 281 ]]
                    -- upvalues: v18 (ref), v19 (ref), v21 (ref), v22 (ref), l_v58_0 (ref), v1 (ref), v32 (ref)
                    if not v18 or not v19 then
                        return;
                    elseif tick() - v21 < v22 then
                        return;
                    elseif l_v58_0 then
                        return;
                    else
                        l_v58_0 = true;
                        local v60, v61, v62, v63, v64 = v1.ClientCall("ConstructHiveCellFromEgg", v18, v19, v32);
                        if v61 then
                            local v65 = require(game.ReplicatedStorage.ClientStatCache);
                            v65:Set({
                                "Eggs", 
                                v32
                            }, v60);
                            v65:Set("DiscoveredBees", v63);
                            v65:Set("Honeycomb", v62);
                            v65:Set({
                                "Totals", 
                                "EggUses"
                            }, v64);
                            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
                        end;
                        l_v58_0 = false;
                        return;
                    end;
                end);
            end;
        end;
    end;
    l_BeePopUp_0.JellyReroll.Visible = v50;
    if v49 then
        if not l_BeePopUp_0:FindFirstChild("BeePopUpColorChange") then
            script.BeePopUpColorChange:Clone().Parent = l_BeePopUp_0;
        end;
    else
        if l_BeePopUp_0:FindFirstChild("BeePopUpColorChange") then
            l_BeePopUp_0.BeePopUpColorChange:Destroy();
        end;
        l_BeePopUp_0.BackgroundColor3 = v7.Frame;
        l_BeePopUp_0.DescBackground.BackgroundColor3 = v7.DescBackground;
        l_BeePopUp_0.Action.BackgroundColor3 = v7.Action;
    end;
    if v54 then
        l_BeePopUp_0.MutationFrame.MutationLabel.Text = v54;
        l_BeePopUp_0.MutationFrame.Visible = true;
        v44(l_BeePopUp_0.MutationFrame);
    else
        l_BeePopUp_0.MutationFrame.Visible = false;
    end;
    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("BeePopUpGamepadButtonClose", function(_, v67, _) --[[ Line: 371 ]]
            -- upvalues: v17 (ref), v0 (ref)
            if v67 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            elseif not v17 then
                return Enum.ContextActionResult.Pass;
            else
                v0.Close();
                return;
            end;
        end, false, Enum.KeyCode.ButtonB);
    end;
end;
v0.Close = function(v69) --[[ Line: 381 ]] --[[ Name: Close ]]
    -- upvalues: v17 (ref), l_BeePopUp_0 (copy), v10 (copy), v12 (copy), v14 (copy), v16 (copy)
    v17 = false;
    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("BeePopUpGamepadButtonClose");
    end;
    if v69 then
        l_BeePopUp_0.Visible = false;
        l_BeePopUp_0.Size = v10;
        l_BeePopUp_0.Discovered.Visible = false;
        l_BeePopUp_0.Discovered.Size = v12;
        l_BeePopUp_0.Thumbnail.Size = v14;
        l_BeePopUp_0.Thumbnail.Position = v16;
        return;
    else
        l_BeePopUp_0:TweenSize(v10, "Out", "Quint", 0.2, true, function(v70) --[[ Line: 401 ]]
            -- upvalues: l_BeePopUp_0 (ref)
            if v70 == Enum.TweenStatus.Completed then
                l_BeePopUp_0.Visible = false;
                return;
            else
                return;
            end;
        end);
        l_BeePopUp_0.Discovered:TweenSize(v12, "Out", "Quint", 0.1, true, function(v71) --[[ Line: 410 ]]
            -- upvalues: l_BeePopUp_0 (ref)
            if v71 == Enum.TweenStatus.Completed then
                l_BeePopUp_0.Discovered.Visible = false;
                return;
            else
                return;
            end;
        end);
        l_BeePopUp_0.Thumbnail:TweenSizeAndPosition(v14, v16, "Out", "Quint", 0.1, true, function(v72) --[[ Line: 419 ]]
            -- upvalues: l_BeePopUp_0 (ref)
            if v72 == Enum.TweenStatus.Completed then
                l_BeePopUp_0.Discovered.Visible = false;
                return;
            else
                return;
            end;
        end);
        return;
    end;
end;
v0.Close(true);
l_BeePopUp_0.CloseOverlay.MouseButton1Click:Connect(function() --[[ Line: 434 ]]
    -- upvalues: v0 (copy)
    v0.Close();
end);
l_BeePopUp_0.CloseButton.MouseButton1Click:Connect(function() --[[ Line: 438 ]]
    -- upvalues: v0 (copy)
    v0.Close();
end);
v1.ClientListen("BeePopup", function(v73, v74, v75, v76, v77, v78, v79, v80, v81) --[[ Line: 445 ]]
    -- upvalues: v0 (copy)
    v0.Show(v73, v74, v75, false, v76, v77, v78, v79, v80, v81);
end);
return v0;