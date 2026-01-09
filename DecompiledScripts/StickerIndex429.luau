local v0 = {};
local v1 = nil;
local v2 = require(game.ReplicatedStorage.ScreenInfo);
local _ = Color3.fromRGB(27, 42, 53);
local function _() --[[ Line: 11 ]] --[[ Name: _getInspector ]]
    return (require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector());
end;
v0.GetMenu = function() --[[ Line: 18 ]] --[[ Name: GetMenu ]]
    -- upvalues: v1 (ref)
    return v1;
end;
v0.Create = function() --[[ Line: 22 ]] --[[ Name: Create ]]
    -- upvalues: v1 (ref), v2 (copy)
    local v5 = Color3.fromRGB(255, 249, 64);
    v1 = require(game.ReplicatedStorage.Menus).Make("Sticker Index", v5);
    v1.DisplayName = "Sticker Index";
    v1.RowsUnsized = true;
    v1.ForceVerticalScrollBarVisible = true;
    v1.BackgroundTransparency = 0;
    v1.PreserverScrollPosition = true;
    v1.BlockMouse = true;
    v1.ContentColor = Color3.fromRGB(217, 205, 67);
    v1.DoOnOpen(function() --[[ Line: 42 ]]
        local v6 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();
        if v6 then
            v6:SetMode("Index");
        end;
    end);
    v1.DoOnClose(function() --[[ Line: 49 ]]
        local v7 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();
        if v7 then
            v7:SetMode("Book");
        end;
    end);
    v1.AddRow(function() --[[ Line: 57 ]]
        return {
            TitleBar = {
                Color = Color3.fromRGB(255, 249, 64), 
                Name = "Sticker Index"
            }
        };
    end);
    v1.AddRow(function() --[[ Line: 63 ]]
        -- upvalues: v2 (ref)
        local v8 = script.InboxDesc:Clone();
        v2.ResizeGui(v8);
        return v8;
    end, {
        Center = true
    });
    local v9 = require(game.ReplicatedStorage.CosmeticTypes);
    local v10 = {
        {
            CosmeticType = "Cub Skin", 
            Title = "Cub Skins"
        }, 
        {
            CosmeticType = "Hive Skin", 
            Title = "Hive Skins"
        }, 
        {
            CosmeticType = "Voucher", 
            Title = "Vouchers"
        }, 
        {
            CosmeticType = "Sticker", 
            Title = "Hive Stickers"
        }
    };
    local v11 = v2.GetTileScale();
    for _, v13 in ipairs(v10) do
        local v14 = v9.Get(v13.CosmeticType);
        v1.AddRow(function() --[[ Line: 104 ]]
            -- upvalues: v2 (ref), v14 (copy), v13 (copy)
            local v15 = script.TitleRowFrame:Clone();
            v2.ResizeGui(v15);
            v15:FindFirstChild("CosmeticIcon" .. 1).Image = v14.Icon;
            v15:FindFirstChild("CosmeticIcon" .. 2).Image = v14.Icon;
            for _, v17 in ipairs({
                v15.TextLabel, 
                v15.TextLabel.TextLabel
            }) do
                v17.Text = v13.Title;
            end;
            return v15;
        end, {
            Center = true
        });
        local l_CosmeticType_0 = v13.CosmeticType;
        v1.AddRow(function() --[[ Line: 165 ]]
            -- upvalues: v2 (ref), v9 (copy), l_CosmeticType_0 (copy), v13 (copy)
            local v19 = script.StackCountLabel:Clone();
            v2.ResizeGui(v19);
            local _ = require(game.ReplicatedStorage.Stickers.StickerTypes);
            local _ = v9.GetStickersOfType(l_CosmeticType_0);
            local v22 = v9.GetNumReal(v13.CosmeticType);
            local v23 = require(game.ReplicatedStorage.Stickers);
            local v24 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local _, _, v27 = v23.GetTypesInBookMap(v24);
            v19.Text = "\226\128\162 You have " .. tostring(v27[v13.CosmeticType] or 0) .. "/" .. v22 .. " " .. v13.Title .. " types in your Sticker Book";
            v19.TextScaled = true;
            return v19;
        end, {
            Center = true, 
            SkipPadY = true
        });
        v1.AddRow(function() --[[ Line: 188 ]]
            -- upvalues: v2 (ref), v9 (copy), l_CosmeticType_0 (copy), v13 (copy)
            local v28 = script.StackCountLabel:Clone();
            v2.ResizeGui(v28);
            local v29 = require(game.ReplicatedStorage.StickerStack);
            local v30 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local v31 = v29.GetStickerStackMap(v30);
            local _ = require(game.ReplicatedStorage.Stickers.StickerTypes);
            local v33 = v9.GetStickersOfType(l_CosmeticType_0);
            local v34 = 0;
            for _, v36 in ipairs(v33) do
                if v31[v36] then
                    v34 = v34 + 1;
                end;
            end;
            local v37 = v9.GetNumReal(v13.CosmeticType);
            v28.Text = "\226\128\162 You have " .. tostring(v34) .. "/" .. v37 .. " " .. v13.Title .. " types in your Sticker Stack";
            v28.TextScaled = true;
            return v28;
        end, {
            Center = true, 
            SkipPadY = true
        });
        v1.AddRow(function() --[[ Line: 216 ]]
            -- upvalues: v9 (copy), l_CosmeticType_0 (copy), v11 (copy)
            local v38 = require(game.ReplicatedStorage.Stickers.StickerTypes);
            local v39 = v9.GetStickersOfType(l_CosmeticType_0);
            local v40 = {};
            for _, v42 in ipairs(v39) do
                local v43 = v38.Get(v42);
                if not v43.Test and not v43.System and not v43.HiddenFromIndex then
                    table.insert(v40, v43);
                end;
            end;
            table.sort(v40, function(v44, v45) --[[ Line: 229 ]]
                return v44.SortID < v45.SortID;
            end);
            local v46 = math.ceil(#v40 / 5);
            local v47 = require(game.ReplicatedStorage.Gui.GuiGrid);
            local v48 = 52 * v11;
            local v49 = v47.new({
                TileSize = Vector2.new(v48, v48), 
                Stride = Vector2.new(1.1, 1.1), 
                NumCols = 5, 
                NumRows = v46, 
                SimpleSlots = true
            });
            v49._StickerToTile = {};
            v49.StickerToTile = function(_, v51) --[[ Line: 250 ]]
                -- upvalues: v49 (copy)
                if type(v51) == "string" then
                    return v49._StickerToTile[v51];
                else
                    return v49._StickerToTile[v51:GetIDString()];
                end;
            end;
            v49:DrawGridLines(Color3.fromRGB(217, 205, 67), Color3.fromRGB(181, 171, 56));
            local v52 = require(game.ReplicatedStorage.StickerStack);
            local v53 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
            local v54 = nil;
            v54 = if v53 then v52.GetStickerStackMap(v53) else {};
            local v55 = require(game.ReplicatedStorage.Stickers.StickerFile);
            local v56 = require(game.ReplicatedStorage.Gui.StickerTile);
            for _, v58 in ipairs(v40) do
                local v59 = v56.new({
                    HideCosmeticIcon = true
                });
                local v60 = v55.new();
                v60.TypeID = v58.ID;
                v59:SetStickerFile(v60);
                v59:GrowOnHover();
                v59:SetMouseoverText(v58.Name);
                if v54[v58.Name] then
                    v59:ShowCheckMark();
                end;
                v59:DoOnPress(function() --[[ Line: 299 ]]
                    -- upvalues: v60 (copy)
                    local v61 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();
                    if not v61 then
                        return;
                    elseif v61.Sticker == v60 then
                        v61:ToggleOpen();
                        return;
                    else
                        v61:SetSticker(v60);
                        v61:Open();
                        return;
                    end;
                end);
                v49:AddTile(v59);
            end;
            return v49.Obj;
        end, {
            Center = true
        });
    end;
    return v1;
end;
return v0;