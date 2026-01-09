local v0 = {};
v0.__index = v0;
getLocalUserId = function() --[[ Line: 6 ]] --[[ Name: getLocalUserId ]]
    return (tostring(game:GetService("Players").LocalPlayer.UserId));
end;
v0.VALID_CATAGORIES = {
    Beequip = true, 
    Sticker = true
};
local v72 = {
    Beequip = {
        FileFromData = function(v1) --[[ Line: 23 ]] --[[ Name: FileFromData ]]
            return require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v1);
        end, 
        GetRealTradableFile = function(v2, v3) --[[ Line: 28 ]] --[[ Name: GetRealTradableFile ]]
            v3 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v3);
            if not v3 then
                return nil;
            else
                local v4, v5, _, v7 = require(game.ReplicatedStorage.Beequips).SearchPlayerStatsForFile(v2, v3);
                if not v4 then
                    return nil;
                elseif v5 == "Inbox" or v5 == "Permanents" then
                    return nil;
                else
                    local l_v7_TypeDef_0 = v7:GetTypeDef();
                    if not l_v7_TypeDef_0 then
                        return nil;
                    elseif l_v7_TypeDef_0.Permanent then
                        return nil;
                    else
                        return v7;
                    end;
                end;
            end;
        end, 
        CheckTradeLimits = function(_) --[[ Line: 75 ]] --[[ Name: CheckTradeLimits ]]
            return true;
        end, 
        GetGivableClone = function(v10) --[[ Line: 80 ]] --[[ Name: GetGivableClone ]]
            local v11 = v10:Clone();
            v11:SetInboxTime(os.time());
            return v11;
        end, 
        GetImage = function(v12) --[[ Line: 89 ]] --[[ Name: GetImage ]]
            return v12:GetTypeDef().Icon;
        end, 
        AssembleTradableInventory = function(v13, v14, v15) --[[ Line: 95 ]] --[[ Name: AssembleTradableInventory ]]
            -- upvalues: v0 (copy)
            local v16, v17 = require(game.ReplicatedStorage.Beequips).GetFilesForPlayerStats(v14, true);
            if #v16 <= 0 then
                return {};
            else
                local v18 = {};
                local v19 = {
                    Case = true, 
                    Storage = true
                };
                for _, v21 in ipairs(v16) do
                    if v19[v17[v21].Space] then
                        table.insert(v18, (v0.new(v13, {
                            Category = "Beequip", 
                            File = v21
                        }, v15, nil, v14)));
                    end;
                end;
                return v18;
            end;
        end, 
        AssembleRawTradableInventory = function(v22, v23, v24) --[[ Line: 131 ]] --[[ Name: AssembleRawTradableInventory ]]
            -- upvalues: v0 (copy)
            local v25, v26 = require(game.ReplicatedStorage.Beequips).GetFilesForPlayerStats(v23, true);
            if #v25 <= 0 then
                return {};
            else
                local v27 = {};
                local v28 = {
                    Case = true, 
                    Storage = true
                };
                for _, v30 in ipairs(v25) do
                    if v28[v26[v30].Space] then
                        table.insert(v27, (v0.newRaw(v22, {
                            Category = "Beequip", 
                            File = v30
                        }, v24, nil, v23)));
                    end;
                end;
                return v27;
            end;
        end, 
        IncrementTradeCount = function(v31, _) --[[ Line: 167 ]] --[[ Name: IncrementTradeCount ]]
            local l_TradeCount_0 = v31.Pack.File:GetTradeCount();
            v31.Pack.File:SetTradeCount(l_TradeCount_0 + 1);
        end, 
        GetInspectorGui = function(v34, _) --[[ Line: 173 ]] --[[ Name: GetInspectorGui ]]
            return require(game.ReplicatedStorage.Gui.BQInspector).new(v34.Pack.File):ConstructGui();
        end
    }, 
    Sticker = {
        FileFromData = function(v36) --[[ Line: 185 ]] --[[ Name: FileFromData ]]
            return require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v36);
        end, 
        GetRealTradableFile = function(v37, v38) --[[ Line: 190 ]] --[[ Name: GetRealTradableFile ]]
            local v39 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v38);
            local v40, v41, _ = require(game.ReplicatedStorage.Stickers).GetFileFromPlayerStats(v37, v39);
            if not v40 or v41 ~= "Book" then
                return nil;
            else
                return v40;
            end;
        end, 
        CheckTradeLimits = function(v43) --[[ Line: 210 ]] --[[ Name: CheckTradeLimits ]]
            local l_v43_TypeDef_0 = v43:GetTypeDef();
            if not l_v43_TypeDef_0 then
                return false;
            elseif l_v43_TypeDef_0.TradeLimit and v43.TradeCount >= l_v43_TypeDef_0.TradeLimit then
                return false;
            else
                return true;
            end;
        end, 
        GetGivableClone = function(v45) --[[ Line: 225 ]] --[[ Name: GetGivableClone ]]
            local v46 = v45:Clone();
            v46:ClearLocationData();
            return v46;
        end, 
        GetImage = function(v47) --[[ Line: 234 ]] --[[ Name: GetImage ]]
            return v47:GetImage();
        end, 
        AssembleTradableInventory = function(v48, v49, v50) --[[ Line: 239 ]] --[[ Name: AssembleTradableInventory ]]
            -- upvalues: v0 (copy)
            local v51 = {};
            for _, v53 in ipairs(v49.Stickers.Book) do
                local v54 = v0.new(v48, {
                    Category = "Sticker", 
                    File = v53
                }, v50, nil, v49);
                if v54 then
                    table.insert(v51, v54);
                end;
            end;
            return v51;
        end, 
        AssembleRawTradableInventory = function(v55, v56, v57) --[[ Line: 268 ]] --[[ Name: AssembleRawTradableInventory ]]
            -- upvalues: v0 (copy)
            local v58 = {};
            for _, v60 in ipairs(v56.Stickers.Book) do
                local v61 = v0.newRaw(v55, {
                    Category = "Sticker", 
                    File = v60
                }, v57, nil, v56);
                if v61 then
                    table.insert(v58, v61);
                end;
            end;
            return v58;
        end, 
        IncrementTradeCount = function(v62, v63) --[[ Line: 297 ]] --[[ Name: IncrementTradeCount ]]
            local l_File_0 = v62.Pack.File;
            l_File_0:IncrementTradeCount();
            local v65 = require(game.ReplicatedStorage.StatTools);
            v65.IncrementTotal(v63, {
                "Stickers", 
                "AnyTraded"
            }, 1);
            local l_TypeID_0 = l_File_0.TypeID;
            v65.IncrementTotal(v63, {
                "Stickers", 
                "Traded", 
                (tostring(l_TypeID_0))
            }, 1);
        end, 
        GetInspectorGui = function(v67, _) --[[ Line: 317 ]] --[[ Name: GetInspectorGui ]]
            local v69 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerInfoBox).new({
                ShowSources = true, 
                ShowFlavor = false, 
                ShowButtons = false
            });
            local l_v67_File_0 = v67:GetFile();
            v69:SetSticker(l_v67_File_0);
            return v69.Obj, l_v67_File_0:GetDisplayName();
        end, 
        IsRestricted = function(_) --[[ Line: 339 ]] --[[ Name: IsRestricted ]]

        end
    }
};
v0.Categories = v72;
v0.new = function(v73, v74, v75, v76, _) --[[ Line: 352 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v78 = {
        Validated = false, 
        Owner = v73, 
        ClientSide = v75, 
        Pack = v74
    };
    setmetatable(v78, v0);
    if not v78:Validate(v76) then
        return nil;
    else
        v78.IDString = v78:GetIDString();
        return v78;
    end;
end;
v0.newRaw = function(v79, v80, v81, _, _) --[[ Line: 371 ]] --[[ Name: newRaw ]]
    -- upvalues: v0 (copy)
    local v84 = {
        Validated = false, 
        Owner = v79, 
        ClientSide = v81, 
        Pack = v80
    };
    setmetatable(v84, v0);
    return v84;
end;
v0.Validate = function(v85, v86, v87) --[[ Line: 384 ]] --[[ Name: Validate ]]
    -- upvalues: v0 (copy), v72 (copy)
    if v0.DEBUG_PRINT then
        print("validate 1");
    end;
    local l_Pack_0 = v85.Pack;
    if type(l_Pack_0) ~= "table" then
        return false;
    else
        if v0.DEBUG_PRINT then
            print("validate 1.1");
        end;
        if not l_Pack_0 then
            return false;
        else
            local l_Category_0 = l_Pack_0.Category;
            if v0.DEBUG_PRINT then
                print("validate 1.2");
            end;
            if not l_Category_0 or type(l_Category_0) ~= "string" then
                return false;
            else
                if v0.DEBUG_PRINT then
                    print("validate 1.3");
                end;
                if not v0.VALID_CATAGORIES[l_Category_0] then
                    return false;
                else
                    if v0.DEBUG_PRINT then
                        print("validate 1.4");
                    end;
                    local v90 = v72[l_Category_0];
                    local l_File_1 = l_Pack_0.File;
                    if not l_File_1 then
                        return false;
                    else
                        if v0.DEBUG_PRINT then
                            print("validate 2");
                        end;
                        if type(l_File_1) ~= "table" then
                            return false;
                        elseif v86 or type(v85.Owner) == "table" and v85.Owner.IsTestPlayer or v85.ClientSide and v85.Owner ~= getLocalUserId() then
                            v85.Pack = {
                                Category = l_Category_0, 
                                File = v90.FileFromData(l_File_1)
                            };
                            return true;
                        else
                            local v92 = v87 or if v85.ClientSide then require(game.ReplicatedStorage.ClientStatCache):Get() else require(game.ServerStorage.PlayerTools).GetStats(v85.Owner);
                            if not v92 then
                                return false;
                            else
                                if v0.DEBUG_PRINT then
                                    print("validate 3");
                                end;
                                local v93 = v90.GetRealTradableFile(v92, l_File_1);
                                if not v93 then
                                    return false;
                                else
                                    if v0.DEBUG_PRINT then
                                        print("validate 4");
                                    end;
                                    v85.Pack = {
                                        Category = l_Category_0, 
                                        File = v93
                                    };
                                    return true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
v0.GetCategory = function(v94) --[[ Line: 475 ]] --[[ Name: GetCategory ]]
    return v94.Pack.Category;
end;
v0.IsCubSkin = function(v95) --[[ Line: 479 ]] --[[ Name: IsCubSkin ]]
    if v95.Pack.Category ~= "Sticker" then
        return false;
    else
        local l_v95_File_0 = v95:GetFile();
        if not l_v95_File_0 then
            return false;
        else
            return l_v95_File_0:GetCosmeticType() == "Cub Skin";
        end;
    end;
end;
v0.IsBeequip = function(v97) --[[ Line: 495 ]] --[[ Name: IsBeequip ]]
    return v97.Pack.Category == "Beequip";
end;
v0.IsSticker = function(v98) --[[ Line: 500 ]] --[[ Name: IsSticker ]]
    return v98.Pack.Category == "Sticker";
end;
v0.GetCFuncs = function(v99) --[[ Line: 505 ]] --[[ Name: GetCFuncs ]]
    -- upvalues: v72 (copy)
    return v72[v99.Pack.Category];
end;
v0.CheckTradeLimits = function(v100) --[[ Line: 510 ]] --[[ Name: CheckTradeLimits ]]
    return v100:GetCFuncs().CheckTradeLimits(v100.Pack.File);
end;
v0.GetImage = function(v101) --[[ Line: 514 ]] --[[ Name: GetImage ]]
    return v101:GetCFuncs().GetImage(v101.Pack.File);
end;
v0.GetFile = function(v102) --[[ Line: 518 ]] --[[ Name: GetFile ]]
    return v102.Pack.File;
end;
v0.GetIDString = function(v103) --[[ Line: 522 ]] --[[ Name: GetIDString ]]
    local _ = nil;
    return (("U" .. if type(v103.Owner) == "string" then v103.Owner else tostring(v103.Owner.UserId)) .. ":" .. v103.Pack.Category .. ":") .. v103.Pack.File:GetIDString();
end;
v0.GetFileIDString = function(v105) --[[ Line: 546 ]] --[[ Name: GetFileIDString ]]
    return v105.Pack.File:GetIDString();
end;
v0.Equals = function(v106, v107) --[[ Line: 553 ]] --[[ Name: Equals ]]
    return v106.IDString == v107.IDString;
end;
v0.GetInspectorGui = function(v108) --[[ Line: 558 ]] --[[ Name: GetInspectorGui ]]
    return v108:GetCFuncs().GetInspectorGui(v108);
end;
v0.IncrementTradeCount = function(v109, v110) --[[ Line: 563 ]] --[[ Name: IncrementTradeCount ]]
    v109:GetCFuncs().IncrementTradeCount(v109, v110);
end;
v0.CheckClientSideTypeRestricted = function(v111) --[[ Line: 568 ]] --[[ Name: CheckClientSideTypeRestricted ]]
    local l_v111_File_0 = v111:GetFile();
    if l_v111_File_0:GetDupeFlag() then
        return true, "This item has been flagged as a duplicate and cannot be traded.";
    elseif not l_v111_File_0:GetValidatedFlag() then
        return true, "This item is waiting to be validated by the server. Please try again later.";
    else
        local l_GlobalSettings_0 = workspace.GlobalSettings;
        if v111:IsSticker() then
            if l_GlobalSettings_0.TradeRestrictedStickerTypes:FindFirstChild(l_v111_File_0:GetTypeName()) then
                return true, "This Sticker type is currently trade restricted.";
            end;
        elseif v111:IsBeequip() and not l_GlobalSettings_0.BeequipTradingEnabled.Value then
            return true, "Beequips are currently trade restricted.";
        end;
        return false;
    end;
end;
v0.GetDupeFlag = function(v114) --[[ Line: 602 ]] --[[ Name: GetDupeFlag ]]
    return v114:GetFile():GetDupeFlag();
end;
v0.SetDupeFlag = function(v115, v116) --[[ Line: 606 ]] --[[ Name: SetDupeFlag ]]
    v115:GetFile():SetDupeFlag(v116);
end;
v0.GetValidatedFlag = function(v117) --[[ Line: 610 ]] --[[ Name: GetValidatedFlag ]]
    return v117:GetFile():GetValidatedFlag();
end;
v0.SetValidatedFlag = function(v118, v119) --[[ Line: 614 ]] --[[ Name: SetValidatedFlag ]]
    v118:GetFile():SetValidatedFlag(v119);
end;
return v0;