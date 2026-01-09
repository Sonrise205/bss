local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.Stickers.StickerTypes);
local function _() --[[ Line: 9 ]] --[[ Name: _updateGui ]]
    require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
end;
v0.ResolveFileFromPack = function(v4, _, v6) --[[ Line: 31 ]] --[[ Name: ResolveFileFromPack ]]
    -- upvalues: v0 (copy)
    local v7 = require(game.ReplicatedStorage.Stickers.StickerFile);
    if v4.File then
        return v7.FromData(v4.File);
    elseif not v6 then
        return nil;
    else
        local l_ID_0 = v0.ResolveTypeFromPack(v4).ID;
        local v9 = v7.new();
        v9:Initialize(v6, l_ID_0);
        return v9;
    end;
end;
v0.ResolveTypeFromPack = function(v10) --[[ Line: 66 ]] --[[ Name: ResolveTypeFromPack ]]
    -- upvalues: v2 (copy)
    local v11 = v10.File or v10.Files and v10.Files[1];
    if v11 then
        return (require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v11):GetTypeDef());
    elseif v10.TypeID then
        return v2.GetByID(v10.TypeID);
    else
        local l_Type_0 = v10.Type;
        if not l_Type_0 then
            warn("No sticker type assigned to pack ", v10);
            return nil;
        else
            if type(l_Type_0) == "table" then
                l_Type_0 = if l_Type_0[1] then l_Type_0[math.random(#l_Type_0)] else require(game.ReplicatedStorage.RandomPools).SelectFromMap(l_Type_0);
            end;
            local v13 = v2.Get(l_Type_0);
            if not v13 then
                warn("Invalid sticker type \"", l_Type_0, "\" assigned to pack", v10);
            end;
            return v13;
        end;
    end;
end;
v0.Exists = function(v14) --[[ Line: 128 ]] --[[ Name: Exists ]]
    -- upvalues: v0 (copy)
    local v15 = v0.ResolveTypeFromPack(v14);
    if not v15 then
        return false;
    else
        return true, v15;
    end;
end;
v0.PlayerHas = function(v16, v17) --[[ Line: 135 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v0 (copy)
    if not v17 then
        return false;
    elseif not v0.Exists(v16) then
        return false;
    else
        local v18 = require(game.ReplicatedStorage.Stickers);
        local l_File_0 = v16.File;
        if l_File_0 then
            l_File_0 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(l_File_0);
            local v20, _, _ = v18.SearchPlayerStatsForFile(v17, l_File_0);
            return v20;
        else
            local l_Name_0 = v0.ResolveTypeFromPack(v16).Name;
            local v24 = v16.Amount or 1;
            if v24 == 1 then
                local v25, _ = v18.SearchPlayerStatsForType(v17, l_Name_0);
                return v25;
            else
                local v27 = v18.GetTakablesOfType(v17, l_Name_0, v24);
                return v27 and v24 <= #v27;
            end;
        end;
    end;
end;
v0.CountAmountPlayerHas = function(v28, v29) --[[ Line: 182 ]] --[[ Name: CountAmountPlayerHas ]]
    return require(game.ReplicatedStorage.Stickers).CountStickersOfTypeInBook(v29, v28.Type);
end;
v0.NumericDescription = function(v30, v31) --[[ Line: 190 ]] --[[ Name: NumericDescription ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v30) then
        warn("Sticker does not exist in pack ", v30);
        return nil;
    else
        local v32 = v0.ResolveTypeFromPack(v30);
        local l_Name_1 = v32.Name;
        if v32.CosmeticType == "Sticker" then
            l_Name_1 = l_Name_1 .. " Sticker";
        end;
        local v34 = v30.Amount or 1;
        if v31 or v34 == 1 then
            return "1 " .. l_Name_1;
        else
            return require(game.ReplicatedStorage.NumberCommas)(v34) .. " " .. l_Name_1 .. "s";
        end;
    end;
end;
v0.Title = function(v35, v36) --[[ Line: 215 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v35) then
        warn("Sticker does not exist in pack ", v35);
        return nil;
    else
        local v37 = v0.ResolveTypeFromPack(v35);
        local l_Name_2 = v37.Name;
        if v37.CosmeticType == "Sticker" then
            l_Name_2 = l_Name_2 .. " Sticker";
        end;
        local v39 = v35.Amount or 1;
        if v36 or v39 == 1 then
            return l_Name_2;
        else
            return require(game.ReplicatedStorage.NumberCommas)(v39) .. " " .. l_Name_2 .. "s";
        end;
    end;
end;
v0.Description = function(v40) --[[ Line: 239 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v40) then
        return nil;
    else
        return v0.ResolveTypeFromPack(v40).Description;
    end;
end;
v0.GetCost = function(_, _) --[[ Line: 245 ]] --[[ Name: GetCost ]]
    return nil;
end;
v0.CanPurchase = function(_) --[[ Line: 249 ]] --[[ Name: CanPurchase ]]
    return false;
end;
v0.CanGive = function(v44, v45) --[[ Line: 253 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v44, v45) then
        warn("sticker does not exist", v44);
        return false;
    else
        if v44.TreasureID ~= nil then
            local l_Treasures_0 = v45.Treasures;
            if not l_Treasures_0 then
                l_Treasures_0 = {};
                v45.Treasures = l_Treasures_0;
            end;
            for _, v48 in ipairs(l_Treasures_0) do
                if v48 == v44.TreasureID then
                    return false;
                end;
            end;
        end;
        local v49 = require(game.ReplicatedStorage.Stickers);
        if v44.File then
            local v50 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v44.File);
            local v51, _, _ = v49.SearchPlayerStatsForFile(v45, v50);
            if v51 then
                warn("Player already has this sticker");
                print(v44);
                return false;
            end;
        end;
        return true;
    end;
end;
local function v65(v54, _, v56, v57, v58) --[[ Line: 296 ]] --[[ Name: _clientStickerReceivedPostProcess ]]
    local v59 = require(game.ReplicatedStorage.AlertBoxes);
    local v60 = true;
    if v54.Logged ~= nil then
        v60 = v54.Logged == true;
    end;
    if not v58 then
        v58 = 1;
    end;
    local v61 = "+" .. tostring(v58) .. " " .. v56:GetDisplayName();
    if v58 > 1 then
        v61 = v61 .. "s";
    end;
    if not v54.HideSource then
        local v62 = v54.VisibleSource or v54.Source or v54.Sources and v54.Sources[1];
        if v62 then
            if type(v62) == "table" then
                v62 = v62[1];
            end;
            v61 = v61 .. " (from " .. tostring(v62) .. ")";
        end;
    end;
    local v63 = nil;
    if not v57 then
        v57 = v56:GetStorageName();
    end;
    if v57 == "Inbox" then
        v61 = v61 .. " (Sent To Sticker Inbox)";
        if v54.OpenMenu then
            v63 = "Sticker Inbox";
        end;
    elseif v57 == "Book" then
        local l_v56_TypeDef_0 = v56:GetTypeDef();
        if v54.OpenMenu or l_v56_TypeDef_0.Permanent then
            v63 = "Sticker Book";
        end;
    end;
    if v63 then
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).OpenToInspectSticker(v56);
    end;
    v59:Push(v61, nil, nil, not v60, false);
    require(game.ReplicatedStorage.Gui.QuestMenu).Update();
end;
v0._GiveSingle = function(v66, v67, v68, v69) --[[ Line: 382 ]] --[[ Name: _GiveSingle ]]
    -- upvalues: v0 (copy), v1 (copy), v65 (copy)
    if not v0.CanGive(v66, v67, v68) then
        return false;
    else
        if v66.TreasureID then
            local l_Treasures_1 = v67.Treasures;
            local v71 = false;
            for _, v73 in ipairs(l_Treasures_1) do
                if v73 == v66.TreasureID then
                    v71 = true;
                    break;
                end;
            end;
            if not v71 then
                table.insert(l_Treasures_1, v66.TreasureID);
            end;
        end;
        local _ = v66.File == nil;
        local v75 = v0.ResolveFileFromPack(v66, v67, v68);
        if v68 then
            if not v75 then
                print("no file resolved");
                return false;
            elseif v66.ServerAlertReward then
                require(game.ServerStorage.PlayerTools).AlertAll("\240\159\142\137 " .. v68.Name .. " earned the " .. v66.Type .. "! \240\159\142\137", "Gold");
            end;
        elseif not v75 then
            print("no file resolved");
            return false;
        end;
        local v76, v77 = require(game.ReplicatedStorage.Stickers).GiveStickerToPlayerStats(v67, v75, v66.Source or v66.Sources, v66.Inbox);
        if not v76 then
            return false;
        else
            if v68 then
                require(game.ServerStorage.TradeDupeDetector).AddItemPack(v68, {
                    Category = "Sticker", 
                    Type = v66.Type, 
                    File = v75
                }, true);
                if not v66.Mute then
                    local v78 = {
                        SkipPostProcessing = v69, 
                        File = v75
                    };
                    for v79, v80 in pairs(v66) do
                        v78[v79] = v80;
                    end;
                    v1.ServerCall("ServerItemPackEvent", v68, "Give", v78);
                end;
                if v77 ~= "Inbox" then
                    local l_OnGive_0 = v75:GetCosmeticTypeDef().OnGive;
                    if l_OnGive_0 then
                        l_OnGive_0(v68, v75);
                    end;
                end;
            else
                if not v69 then
                    v65(v66, v67, v75, v77);
                end;
                local v82 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu);
                v82.UpdateSticker(v75);
                require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
                local v83 = nil;
                if v77 == "Inbox" then
                    if v66.OpenMenu then
                        v83 = "Sticker Inbox";
                    end;
                elseif v77 == "Book" then
                    local l_v75_TypeDef_0 = v75:GetTypeDef();
                    if v66.OpenMenu or l_v75_TypeDef_0.Permanent then
                        v83 = "Sticker Book";
                    end;
                end;
                if v83 then
                    v82.OpenToInspectSticker(v75);
                end;
            end;
            return true, v75, v77;
        end;
    end;
end;
v0.Give = function(v85, v86, v87) --[[ Line: 569 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v1 (copy), v65 (copy)
    if not v0.Exists(v85) then
        return false;
    elseif v85.File then
        return v0._GiveSingle(v85, v86, v87, v85.SkipPostProcessing);
    else
        local v88 = v85.Amount or 1;
        if v88 == 1 then
            return v0._GiveSingle(v85, v86, v87, v85.SkipPostProcessing);
        elseif v88 <= 0 then
            return false;
        elseif v87 then
            local v89 = {};
            local v90 = nil;
            for _ = 1, v88 do
                local v92, v93, v94 = v0._GiveSingle(v85, v86, v87, true);
                if v92 then
                    if not v90 then
                        v90 = v94;
                    elseif v94 == "Inbox" then
                        v90 = "Inbox";
                    end;
                    table.insert(v89, v93);
                else
                    break;
                end;
            end;
            if #v89 <= 0 then
                return false;
            else
                local v95 = {
                    LastGivenFile = v89[#v89]
                };
                for v96, v97 in pairs(v85) do
                    v95[v96] = v97;
                end;
                v1.ServerCall("ServerItemPackEvent", v87, "Give", v95, v88);
                return true, v89[1];
            end;
        else
            local v98 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v85.LastGivenFile);
            v65(v85, v86, v98, nil, v88);
            return true, v98.LastGivenFile;
        end;
    end;
end;
v0._TakeFile = function(v99, v100, v101, v102) --[[ Line: 682 ]] --[[ Name: _TakeFile ]]
    -- upvalues: v1 (copy)
    v99 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v99);
    local v103 = v99:Clone();
    local v104, _, _ = require(game.ReplicatedStorage.Stickers).RemoveStickerFromPlayerStats(v100, v99);
    if not v104 then
        return false, "Could not find the sticker";
    else
        if v101 then
            require(game.ServerStorage.TradeDupeDetector).RemoveItemPack({
                Category = "Sticker", 
                File = v99
            });
            if v103:IsPlaced() then
                require(game.ServerStorage.StickerManager.StickerEditor).PeelSticker(v103:Clone(), v101);
            end;
            if v102 then
                if not v102.Mute then
                    local v107 = {};
                    for v108, v109 in pairs(v102) do
                        v107[v108] = v109;
                    end;
                    v107.File = v103;
                    v1.ServerCall("ServerItemPackEvent", v101, "Take", v107);
                end;
                require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(v101);
            end;
            local l_OnTake_0 = v99:GetCosmeticTypeDef().OnTake;
            if l_OnTake_0 then
                l_OnTake_0(v101, v99);
            end;
        else
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(v99, true);
            if v102 then
                if v99 and not v102.Mute then
                    local v111 = true;
                    if v102.Alert ~= nil then
                        v111 = v102.Alert == true;
                    end;
                    local v112 = true;
                    if v102.Logged ~= nil then
                        v112 = v102.Logged == true;
                    end;
                    if v111 and not v102.Expired then
                        local v113 = "-1 " .. v99:GetDisplayName();
                        require(game.ReplicatedStorage.AlertBoxes):Push(v113, nil, nil, not v112, false);
                    end;
                end;
                require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
            end;
        end;
        return true, v103;
    end;
end;
v0._TakeType = function(v114, v115, v116, v117) --[[ Line: 776 ]] --[[ Name: _TakeType ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v118 = v114.Amount or 1;
    local v119 = require(game.ReplicatedStorage.Stickers).GetTakablesOfType(v115, v117, v118);
    if not v119 or #v119 < v118 then
        return false, "Could not find stickers";
    else
        local v120 = v119[1]:Clone();
        for _, v122 in ipairs(v119) do
            local _, _ = v0._TakeFile(v122, v115, v116, nil);
        end;
        if v116 then
            if not v114.Mute then
                local v125 = table.clone(v114);
                v1.ServerCall("ServerItemPackEvent", v116, "Take", v125);
            end;
            require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(v116);
        else
            if not v114.Mute then
                local v126 = true;
                if v114.Alert ~= nil then
                    v126 = v114.Alert == true;
                end;
                local v127 = true;
                if v114.Logged ~= nil then
                    v127 = v114.Logged == true;
                end;
                if v126 and not v114.Expired then
                    local v128 = "-" .. tostring(v118) .. " " .. v120:GetDisplayName();
                    if v118 > 1 then
                        v128 = v128 .. "s";
                    end;
                    require(game.ReplicatedStorage.AlertBoxes):Push(v128, nil, nil, not v127, false);
                end;
            end;
            require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
        end;
        return true;
    end;
end;
v0.Take = function(v129, v130, v131) --[[ Line: 847 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy)
    local v132, v133 = v0.Exists(v129);
    if not v132 then
        return false;
    else
        local _ = require(game.ReplicatedStorage.Stickers.StickerFile);
        if v129.File then
            local v135, _ = v0._TakeFile(v129.File, v130, v131, v129);
            return v135;
        else
            return v0._TakeType(v129, v130, v131, v133.ID);
        end;
    end;
end;
v0.TakeOld = function(v137, v138, v139) --[[ Line: 879 ]] --[[ Name: TakeOld ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v137) then
        return false;
    else
        local l_File_1 = v137.File;
        if not l_File_1 then

        end;
        l_File_1 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(l_File_1);
        local v141 = l_File_1:Clone();
        local v142, _, _ = require(game.ReplicatedStorage.Stickers).RemoveStickerFromPlayerStats(v138, l_File_1);
        if not v142 then
            return false, "Could not find the sticker";
        else
            if v139 then
                if v141:IsPlaced() then
                    require(game.ServerStorage.StickerManager.StickerEditor).PeelSticker(v141:Clone(), v139);
                end;
                if not v137.Mute then
                    local v145 = {};
                    for v146, v147 in pairs(v137) do
                        v145[v146] = v147;
                    end;
                    v145.File = v141;
                    v1.ServerCall("ServerItemPackEvent", v139, "Take", v145);
                end;
                require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(v139);
                local l_OnTake_1 = l_File_1:GetCosmeticTypeDef().OnTake;
                if l_OnTake_1 then
                    l_OnTake_1(v139, l_File_1);
                end;
            else
                require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(l_File_1, true);
                if l_File_1 and not v137.Mute then
                    local v149 = true;
                    if v137.Alert ~= nil then
                        v149 = v137.Alert == true;
                    end;
                    local v150 = true;
                    if v137.Logged ~= nil then
                        v150 = v137.Logged == true;
                    end;
                    if v149 and not v137.Expired then
                        local v151 = "-1 " .. l_File_1:GetTypeName();
                        if l_File_1:GetCosmeticType() == "Sticker" then
                            v151 = v151 .. " Sticker";
                        end;
                        require(game.ReplicatedStorage.AlertBoxes):Push(v151, nil, nil, not v150, false);
                    end;
                end;
                require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Sticker");
            end;
            return true;
        end;
    end;
end;
v0.Equippable = function(_, _, _) --[[ Line: 970 ]] --[[ Name: Equippable ]]
    return false;
end;
v0.PlayerHasEquipped = function(_, _) --[[ Line: 977 ]] --[[ Name: PlayerHasEquipped ]]
    return false;
end;
v0.PurchaseEffect = function(_, _, _) --[[ Line: 982 ]] --[[ Name: PurchaseEffect ]]

end;
v0.Icon = function(v160) --[[ Line: 989 ]] --[[ Name: Icon ]]
    -- upvalues: v0 (copy)
    local v161 = v0.ResolveTypeFromPack(v160);
    if not v161 then
        return nil;
    else
        return v161.Image;
    end;
end;
return v0;