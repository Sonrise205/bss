local v0 = {};
local v1 = require(game.ReplicatedStorage.Menus);
local v2 = require(game.ReplicatedStorage.Cubs.CubSkins);
local v3 = require(game.ReplicatedStorage.ScreenInfo);
local v4 = require(game.ReplicatedStorage.ClientStatCache);
local v5 = require(game.ReplicatedStorage.StatTools);
local _ = require(game.ReplicatedStorage.Gui.MouseoverBox);
local v7 = script.CubSkinRow:Clone();
v3.ResizeGui(v7);
local v8 = script.TitleBar:Clone();
v3.ResizeGui(v8);
local v9 = script.EquippedRow:Clone();
v3.ResizeGui(v9);
local v10 = script.YourCubRow:Clone();
v3.ResizeGui(v10);
local v11 = script.ErrorBar:Clone();
v3.ResizeGui(v11);
local v12 = script.PadBar:Clone();
v3.ResizeGui(v12);
local v13 = script.SkinEquipNotice:Clone();
v3.ResizeGui(v13);
local v14 = nil;
local v15 = nil;
v0.Create = function() --[[ Line: 55 ]] --[[ Name: Create ]]
    -- upvalues: v1 (copy), v15 (ref), v8 (copy), v14 (ref), v10 (copy), v4 (copy), v5 (copy), v2 (copy), v11 (copy), v12 (copy), v9 (copy), v7 (copy), v13 (copy)
    local v16 = v1.Make("CubConsole", script.MenuColor.Value);
    v15 = v16;
    v16.RowsUnsized = true;
    v16.ForceVerticalScrollBarVisible = true;
    v16.BlockMouse = true;
    v16.AddRow(function() --[[ Line: 66 ]]
        return {
            TitleBar = {
                Name = "Cub Console", 
                Color = script.MenuColor.Value
            }
        };
    end);
    local function _(v17, v18) --[[ Line: 78 ]] --[[ Name: pushSubtitle ]]
        -- upvalues: v16 (copy), v8 (ref)
        v16.AddRow(function() --[[ Line: 80 ]]
            -- upvalues: v18 (copy), v8 (ref), v17 (copy)
            if v18 and not v18() then
                return nil;
            else
                local v19 = v8:Clone();
                local l_Offset_0 = v19.Size.X.Offset;
                local l_Offset_1 = v19.Size.Y.Offset;
                v19.Size = UDim2.new(0, l_Offset_0, 0, l_Offset_1 * 1.25);
                v19.Title.Text = v17;
                v19.Title.TextSize = v19.Title.TextSize * 1.25;
                return v19;
            end;
        end);
    end;
    local l_AddRow_0 = v16.AddRow;
    local v24 = nil;
    local v25 = "Your Cub Buddy:";
    local l_v24_0 = v24 --[[ copy: 4 -> 10 ]];
    local l_v25_0 = v25 --[[ copy: 5 -> 11 ]];
    l_AddRow_0(function() --[[ Line: 80 ]]
        -- upvalues: l_v24_0 (copy), v8 (ref), l_v25_0 (copy)
        if l_v24_0 and not l_v24_0() then
            return nil;
        else
            local v28 = v8:Clone();
            local l_Offset_2 = v28.Size.X.Offset;
            local l_Offset_3 = v28.Size.Y.Offset;
            v28.Size = UDim2.new(0, l_Offset_2, 0, l_Offset_3 * 1.25);
            v28.Title.Text = l_v25_0;
            v28.Title.TextSize = v28.Title.TextSize * 1.25;
            return v28;
        end;
    end);
    l_AddRow_0 = function(v31, _) --[[ Line: 103 ]] --[[ Name: submitName ]]
        -- upvalues: v14 (ref), v10 (ref), v4 (ref), v5 (ref)
        if not v14 then
            return;
        else
            local _ = v10:Clone();
            local v34 = v4:Get();
            local v35 = v5.GetEquippedCubFile(v34);
            if not v31 then
                if v35 then
                    v14.Text = v35.Name or "N/A";
                end;
                return;
            else
                local l_Text_0 = v14.Text;
                local v37 = string.len(l_Text_0);
                local v38 = nil;
                if v37 <= 0 then
                    v38 = "Name cannot be empty";
                elseif v37 > 16 then
                    v38 = "Name cannot exceed " .. 16 .. " characters";
                end;
                if v38 then
                    require(game.ReplicatedStorage.AlertBoxes):Push(v38, nil, "Red");
                    if v35 then
                        v14.Text = v35.Name or "N/A";
                    end;
                    return;
                else
                    require(game.ReplicatedStorage.Events).ClientCall("PlayerCubCommand", "RenameCub", {
                        Name = l_Text_0
                    });
                    return;
                end;
            end;
        end;
    end;
    v16.AddRow(function() --[[ Line: 155 ]]
        -- upvalues: v10 (ref), v4 (ref), v5 (ref), v14 (ref), v2 (ref), l_AddRow_0 (copy)
        local v39 = v10:Clone();
        local v40 = v4:Get();
        local v41 = v5.GetEquippedCubFile(v40);
        v14 = nil;
        if not v41 then
            return nil;
        else
            v14 = v39.NameFrame.TextField;
            v14.AutoLocalize = false;
            if v41 then
                local v42 = require(game.ReplicatedStorage.AgeString)(v41.Age);
                v39.AgeFrame.AgeLabel.Text = v42;
                v39.AgeFrame.AgeLabel.TextScaled = string.len(v42) > 8;
                v39.SkinFrame.SkinLabel.Text = "Skin: " .. v41.Skin .. " Cub";
                v39.NameFrame.TextField.Text = v41.Name or "N/A";
                local v43 = v2.GetType(v41.Skin);
                v39.Icon.Image = v43.Thumbnail;
            end;
            v14.FocusLost:Connect(l_AddRow_0);
            return v39;
        end;
    end);
    v16.AddRow(function() --[[ Line: 195 ]]
        -- upvalues: v10 (ref), v4 (ref), v5 (ref), v11 (ref)
        local _ = v10:Clone();
        local v45 = v4:Get();
        if v5.GetEquippedCubFile(v45) then
            return nil;
        else
            return v11:Clone();
        end;
    end);
    v16.AddRow(function() --[[ Line: 210 ]]
        -- upvalues: v12 (ref)
        return v12:Clone();
    end);
    local function v48() --[[ Line: 218 ]]
        -- upvalues: v10 (ref), v4 (ref), v5 (ref)
        local _ = v10:Clone();
        local v47 = v4:Get();
        if not v47 then
            return nil;
        else
            return v5.GetEquippedCubFile(v47) ~= nil;
        end;
    end;
    v24 = v16.AddRow;
    local v49 = "Options:";
    local l_v48_0 = v48 --[[ copy: 3 -> 12 ]];
    v24(function() --[[ Line: 80 ]]
        -- upvalues: l_v48_0 (copy), v8 (ref), v49 (copy)
        if l_v48_0 and not l_v48_0() then
            return nil;
        else
            local v51 = v8:Clone();
            local l_Offset_4 = v51.Size.X.Offset;
            local l_Offset_5 = v51.Size.Y.Offset;
            v51.Size = UDim2.new(0, l_Offset_4, 0, l_Offset_5 * 1.25);
            v51.Title.Text = v49;
            v51.Title.TextSize = v51.Title.TextSize * 1.25;
            return v51;
        end;
    end);
    v16.AddRow(function() --[[ Line: 228 ]]
        -- upvalues: v10 (ref), v4 (ref), v5 (ref), v9 (ref)
        local _ = v10:Clone();
        local v55 = v4:Get();
        if not v55 then
            return nil;
        elseif not v5.GetEquippedCubFile(v55) then
            return nil;
        else
            local v56 = v9:Clone();
            if v5.CubIsActive(v55) then
                v56.ButtonOff.BackgroundTransparency = 0.7;
            else
                v56.ButtonOn.BackgroundTransparency = 0.7;
            end;
            local v57 = false;
            v56.ButtonOn.MouseButton1Click:Connect(function() --[[ Line: 251 ]]
                -- upvalues: v57 (ref), v56 (copy), v55 (copy)
                if v57 then
                    return;
                else
                    v57 = true;
                    v56.ButtonOn.BackgroundTransparency = 0;
                    v56.ButtonOff.BackgroundTransparency = 0.7;
                    require(game.ReplicatedStorage.Events).ClientCall("PlayerCubCommand", "SetActive", {
                        Active = true
                    });
                    v55.Cubs.Active = true;
                    wait(0.2);
                    v57 = false;
                    return;
                end;
            end);
            local v58 = false;
            v56.ButtonOff.MouseButton1Click:Connect(function() --[[ Line: 269 ]]
                -- upvalues: v58 (ref), v56 (copy), v55 (copy)
                if v58 then
                    return;
                else
                    v58 = true;
                    v56.ButtonOff.BackgroundTransparency = 0;
                    v56.ButtonOn.BackgroundTransparency = 0.7;
                    require(game.ReplicatedStorage.Events).ClientCall("PlayerCubCommand", "SetActive", {
                        Active = false
                    });
                    v55.Cubs.Active = false;
                    wait(0.2);
                    v58 = false;
                    return;
                end;
            end);
            return v56;
        end;
    end);
    v16.AddRow(function() --[[ Line: 291 ]]
        -- upvalues: v10 (ref), v4 (ref), v5 (ref), v12 (ref)
        local _ = v10:Clone();
        local v60 = v4:Get();
        if not v60 then
            return nil;
        elseif not v5.GetEquippedCubFile(v60) then
            return nil;
        else
            return v12:Clone();
        end;
    end);
    v48 = v2.GetOrderedTypes();
    v24 = function(v61, v62) --[[ Line: 317 ]] --[[ Name: skinBox ]]
        -- upvalues: v7 (ref), v4 (ref), v5 (ref)
        local v63 = v7:Clone();
        v63.Title.Text = v61.Name .. " Cub";
        local l_DescText_0 = v63.DescFrame.DescText;
        local l_Description_0 = v61.Description;
        if type(l_Description_0) == "function" then
            l_Description_0 = l_Description_0();
        end;
        l_DescText_0.Text = l_Description_0;
        l_DescText_0.TextScaled = v61.DescTextScaled;
        if v61.DisplayTag then
            v63.TagFrame.TagText.Text = v61.DisplayTag;
            v63.TagFrame.Visible = true;
        else
            v63.TagFrame.Visible = false;
        end;
        v63.Shadeout.Visible = not v62;
        local v66 = false;
        local v67 = v4:Get();
        if not v67 then
            return nil;
        else
            local v68 = v5.GetEquippedCubFile(v67);
            if v68 then
                v66 = v68.Skin == v61.Name;
            end;
            v63.EquippedTag.Visible = v66;
            v63.Icon.Image = v61.Thumbnail;
            v63.EquipButton.Visible = false;
            if v62 then
                return v63;
            else
                v63.EquipButton.Visible = false;
                return v63;
            end;
        end;
    end;
    v25 = v16.AddRow;
    local v69 = nil;
    local v70 = "Your Skins:";
    local l_v69_0 = v69 --[[ copy: 7 -> 13 ]];
    local l_v70_0 = v70 --[[ copy: 8 -> 14 ]];
    v25(function() --[[ Line: 80 ]]
        -- upvalues: l_v69_0 (copy), v8 (ref), l_v70_0 (copy)
        if l_v69_0 and not l_v69_0() then
            return nil;
        else
            local v73 = v8:Clone();
            local l_Offset_6 = v73.Size.X.Offset;
            local l_Offset_7 = v73.Size.Y.Offset;
            v73.Size = UDim2.new(0, l_Offset_6, 0, l_Offset_7 * 1.25);
            v73.Title.Text = l_v70_0;
            v73.Title.TextSize = v73.Title.TextSize * 1.25;
            return v73;
        end;
    end);
    v16.AddRow(function() --[[ Line: 440 ]]
        -- upvalues: v13 (ref)
        return v13:Clone();
    end);
    v16.AddRow(function() --[[ Line: 445 ]]
        -- upvalues: v4 (ref), v5 (ref), v11 (ref)
        local v76 = v4:Get();
        if not v76 then
            return nil;
        else
            local v77 = v5.GetCubInfo(v76);
            if v77 and #v77.Skins > 0 then
                return nil;
            else
                local v78 = v11:Clone();
                v78.Title.Text = " ( You don't have any skins )";
                return v78;
            end;
        end;
    end);
    for _, v80 in ipairs(v48) do
        v16.AddRow(function() --[[ Line: 467 ]]
            -- upvalues: v4 (ref), v5 (ref), v80 (copy), v24 (copy)
            local v81 = v4:Get();
            if not v81 then
                return nil;
            elseif v5.HasCubSkin(v81, v80.Name) then
                return (v24(v80, true));
            else
                return nil;
            end;
        end);
    end;
    v16.AddRow(function() --[[ Line: 481 ]]
        -- upvalues: v12 (ref)
        return v12:Clone();
    end);
    v25 = v16.AddRow;
    v69 = nil;
    v70 = "Unowned Skins:";
    local l_v70_1 = v70 --[[ copy: 8 -> 15 ]];
    v25(function() --[[ Line: 80 ]]
        -- upvalues: v69 (copy), v8 (ref), l_v70_1 (copy)
        if v69 and not v69() then
            return nil;
        else
            local v83 = v8:Clone();
            local l_Offset_8 = v83.Size.X.Offset;
            local l_Offset_9 = v83.Size.Y.Offset;
            v83.Size = UDim2.new(0, l_Offset_8, 0, l_Offset_9 * 1.25);
            v83.Title.Text = l_v70_1;
            v83.Title.TextSize = v83.Title.TextSize * 1.25;
            return v83;
        end;
    end);
    for _, v87 in ipairs(v48) do
        v16.AddRow(function() --[[ Line: 493 ]]
            -- upvalues: v4 (ref), v5 (ref), v87 (copy), v24 (copy)
            local v88 = v4:Get();
            if not v88 then
                return nil;
            elseif not v5.HasCubSkin(v88, v87.Name) then
                return (v24(v87, false));
            else
                return nil;
            end;
        end);
    end;
    v16.AddRow(function() --[[ Line: 507 ]]
        -- upvalues: v4 (ref), v5 (ref), v48 (copy), v11 (ref)
        local v89 = v4:Get();
        local v90 = v5.GetCubInfo(v89);
        if not v90 then
            return nil;
        elseif #v90.Skins < #v48 then
            return nil;
        else
            local v91 = v11:Clone();
            v91.Title.Text = " ( You own all the skins )";
            return v91;
        end;
    end);
    v16.AddRow(function() --[[ Line: 525 ]]
        -- upvalues: v12 (ref)
        return v12:Clone();
    end);
    return v16;
end;
v0.Update = function() --[[ Line: 541 ]] --[[ Name: Update ]]
    -- upvalues: v15 (ref), v14 (ref)
    if not v15 then
        return;
    elseif not v15.IsOpen then
        return;
    elseif v14 and v14:IsFocused() then
        return;
    else
        v15.ConstructContent();
        return;
    end;
end;
return v0;