local v0 = {};
local v1 = require(game.ReplicatedStorage.Beequips.BeequipTypes);
local v2 = require(game.ReplicatedStorage.Events);
local function v7() --[[ Line: 27 ]] --[[ Name: _updateGui ]]
    local v3 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager);
    for _, v5 in ipairs({
        "Case", 
        "Storage"
    }) do
        local v6 = v3.GetByName("Beequip " .. v5);
        if v6 then
            v6:Update();
        end;
    end;
    require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Beequip");
end;
v0.ResolveFileFromPack = function(v8, _, v10) --[[ Line: 49 ]] --[[ Name: ResolveFileFromPack ]]
    local v11 = require(game.ReplicatedStorage.Beequips.BeequipFile);
    if v8.File then
        return v11.FromData(v8.File);
    elseif not v10 then
        return nil;
    else
        local l_Type_0 = v8.Type;
        if not l_Type_0 then
            warn("Beequip itempackage does not define beequip type");
            return nil;
        else
            return (v11.new(l_Type_0, v8.Quality, v10));
        end;
    end;
end;
v0.ResolveTypeFromPack = function(v13) --[[ Line: 77 ]] --[[ Name: ResolveTypeFromPack ]]
    local v14 = nil;
    v14 = if v13.File then v13.File.T else v13.Type;
    if not v14 then
        return nil;
    else
        return require(game.ReplicatedStorage.Beequips.BeequipTypes).Get(v14);
    end;
end;
v0.Exists = function(v15) --[[ Line: 105 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    if v15.File then
        return true;
    else
        return v1.Exists(v15.Type);
    end;
end;
v0.PlayerHas = function(v16, v17) --[[ Line: 117 ]] --[[ Name: PlayerHas ]]
    local v18 = require(game.ReplicatedStorage.Beequips);
    if v16.File then
        local v19 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v16.File);
        local v20, v21, v22 = v18.SearchPlayerStatsForFile(v17, v19);
        return v20, v21, v22;
    elseif v16.Type then
        return v18.PlayerHasBeequipOfType(v17, v16.Type);
    else
        return false;
    end;
end;
v0.Title = function(v23) --[[ Line: 143 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy)
    local v24 = v0.ResolveTypeFromPack(v23);
    if not v24 then
        return nil;
    else
        return v24.Name;
    end;
end;
v0.Description = function(v25, _) --[[ Line: 154 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    local v27 = v0.ResolveTypeFromPack(v25);
    if not v27 then
        return nil;
    else
        return v27.Description or "Error";
    end;
end;
v0.GetCost = function(_, _) --[[ Line: 168 ]] --[[ Name: GetCost ]]
    return nil;
end;
v0.CanGive = function(v30, v31) --[[ Line: 173 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v30, v31) then
        return false;
    else
        if v30.TreasureID ~= nil then
            local l_Treasures_0 = v31.Treasures;
            if not l_Treasures_0 then
                l_Treasures_0 = {};
                v31.Treasures = l_Treasures_0;
            end;
            for _, v34 in ipairs(l_Treasures_0) do
                if v34 == v30.TreasureID then
                    return false;
                end;
            end;
        end;
        if v30.File then
            local v35 = require(game.ReplicatedStorage.Beequips);
            local v36 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v30.File);
            local v37, _, _ = v35.SearchPlayerStatsForFile(v31, v36);
            if v37 then
                return false;
            end;
        end;
        local v40 = v0.ResolveTypeFromPack(v30);
        if not v40 then
            return false;
        elseif v40.Unique and require(game.ReplicatedStorage.Beequips).PlayerHasBeequipOfType(v31, v40.Name) then
            return false;
        else
            return true;
        end;
    end;
end;
v0.CanPurchase = function(_, _) --[[ Line: 232 ]] --[[ Name: CanPurchase ]]
    return false;
end;
v0.Give = function(v43, v44, v45) --[[ Line: 236 ]] --[[ Name: Give ]]
    -- upvalues: v0 (copy), v2 (copy), v7 (copy)
    if not v0.CanGive(v43, v44, v45) then
        return false;
    else
        if v43.TreasureID then
            local l_Treasures_1 = v44.Treasures;
            local v47 = false;
            for _, v49 in ipairs(l_Treasures_1) do
                if v49 == v43.TreasureID then
                    v47 = true;
                    break;
                end;
            end;
            if not v47 then
                table.insert(l_Treasures_1, v43.TreasureID);
            end;
        end;
        local v50 = v43.File == nil;
        local v51 = v0.ResolveFileFromPack(v43, v44, v45);
        local _ = require(game.ReplicatedStorage.Beequips.BeequipFile);
        if v45 then
            if not v51 then
                return false;
            end;
        elseif not v51 then
            return false;
        end;
        local v53, v54 = require(game.ReplicatedStorage.Beequips).GiveBeequipToPlayerStats(v44, v51);
        if v43.Source == "DapperShop" then
            require(game.ReplicatedStorage.StatTools).IncrementTotal(v44, "DBPurchases", 1);
        end;
        if not v53 then
            return false;
        else
            if v45 then
                require(game.ServerStorage.TradeDupeDetector).AddItemPack(v45, {
                    Category = "Beequip", 
                    Type = v43.Type, 
                    File = v51
                }, v50);
                if not v43.Mute then
                    local v55 = {
                        File = v51
                    };
                    for v56, v57 in pairs(v43) do
                        v55[v56] = v57;
                    end;
                    v2.ServerCall("ServerItemPackEvent", v45, "Give", v55);
                end;
            else
                local v58 = require(game.ReplicatedStorage.AlertBoxes);
                local v59 = true;
                if v43.Logged ~= nil then
                    v59 = v43.Logged == true;
                end;
                local v60 = "+1 " .. v51:GetDisplayName();
                if not v43.HideSource then
                    local v61 = v43.VisibleSource or v43.Source;
                    if v61 and type(v61) == "string" then
                        v60 = v60 .. " (from " .. v61 .. ")";
                    end;
                end;
                local v62 = nil;
                if v54 == "Storage" then
                    v60 = v60 .. " (Sent To Beequip Storage)";
                    if v43.OpenMenu then
                        v62 = "Beequip Storage";
                    end;
                elseif v54 == "Inbox" then
                    v60 = v60 .. " (Sent To Beequip Inbox)";
                    if v43.OpenMenu then
                        v62 = "Beequip Inbox";
                    end;
                elseif v54 == "Permanents" then
                    v60 = v60 .. " (Sent to Permanent Storage)";
                    v62 = "Permanent Beequips";
                elseif v54 == "Case" then
                    local l_v51_TypeDef_0 = v51:GetTypeDef();
                    if v43.OpenMenu or l_v51_TypeDef_0.Permanent then
                        v62 = "Beequip Case";
                    end;
                end;
                v58:Push(v60, nil, nil, not v59, false);
                v7();
                if v62 then
                    local v64 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName(v62);
                    if v64 then
                        local l_Menu_0 = v64.Menu;
                        if l_Menu_0 then
                            l_Menu_0.OpenWithParent();
                        end;
                        local l_BeequipInspector_0 = v64.BeequipInspector;
                        l_BeequipInspector_0:Close();
                        l_BeequipInspector_0:SetBeequipFile(v51);
                        l_BeequipInspector_0:Open();
                    end;
                end;
            end;
            return true, v51;
        end;
    end;
end;
v0.Take = function(v67, v68, v69) --[[ Line: 436 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v2 (copy), v7 (copy)
    if not v0.Exists(v67) then
        return false;
    else
        local l_Location_0 = v67.Location;
        local l_File_0 = v67.File;
        if not l_File_0 then

        end;
        local v72 = require(game.ReplicatedStorage.Beequips.BeequipFile);
        l_File_0 = v72.FromData(l_File_0);
        local v73 = l_Location_0 == "Case";
        local v74 = require(game.ReplicatedStorage.Beequips);
        local v75, v76, v77 = v74.SearchPlayerStatsForFile(v68, l_File_0, v73);
        if not v75 then
            return false, "Could not find the beequip";
        elseif v76 == "Permanents" then
            return false, "Cannot discard permanent Beequips";
        else
            if v76 == "Case" then
                local v78 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v68.Beequips.Case[v77]);
                l_File_0 = v78:FetchBeequip(v68);
                v78:Discard(v68);
            else
                l_File_0 = v68.Beequips[v76][v77];
                l_File_0 = v72.FromData(l_File_0);
                table.remove(v68.Beequips[v76], v77);
                if l_File_0:GetTypeDef().Permanent then
                    v74.AddBeequipToPlayerStorage(v68, l_File_0);
                end;
            end;
            if v69 then
                require(game.ServerStorage.TradeDupeDetector).RemoveItemPack({
                    Category = "Beequip", 
                    File = l_File_0
                });
                if not v67.Mute then
                    v2.ServerCall("ServerItemPackEvent", v69, "Take", v67);
                end;
                require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(v69);
            else
                v7();
                if l_File_0 and not v67.Mute then
                    local v79 = require(game.ReplicatedStorage.AlertBoxes);
                    local v80 = true;
                    if v67.Logged ~= nil then
                        v80 = v67.Logged == true;
                    end;
                    if not v67.Expired then
                        local _ = nil;
                        v79:Push(if l_File_0:GetTypeDef().Permanent then "Sent " .. l_File_0:GetDisplayName() .. " to Permanent Storage" else "-1 " .. l_File_0:GetDisplayName(), nil, nil, true, false);
                    end;
                end;
            end;
            return true;
        end;
    end;
end;
v0.Equippable = function(_, _, _) --[[ Line: 557 ]] --[[ Name: Equippable ]]
    return false;
end;
v0.PlayerHasEquipped = function(_, _) --[[ Line: 566 ]] --[[ Name: PlayerHasEquipped ]]

end;
v0.PurchaseEffect = function(_, _, _) --[[ Line: 574 ]] --[[ Name: PurchaseEffect ]]

end;
v0.Unequip = function(v90, v91, v92) --[[ Line: 581 ]] --[[ Name: Unequip ]]
    -- upvalues: v0 (copy), v2 (copy), v7 (copy)
    if not v0.Exists(v90, v91, v92) then
        return false;
    else
        local l_File_1 = v90.File;
        if not l_File_1 then
            return false;
        else
            l_File_1 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(l_File_1);
            local v94 = require(game.ReplicatedStorage.Beequips).SearchForCaseEntry(v91, l_File_1);
            if not v94 then
                return false;
            else
                l_File_1 = v94:FetchBeequip(v91);
                local v95, v96 = v94:Unequip(v91);
                if not v95 then
                    return;
                else
                    if v92 then
                        if not v90.Mute then
                            v2.ServerCall("ServerItemPackEvent", v92, "Unequip", v90);
                            return;
                        end;
                    else
                        v7();
                        if v96 and not v90.Mute then
                            local v97 = require(game.ReplicatedStorage.AlertBoxes);
                            local v98 = true;
                            if v90.Logged ~= nil then
                                v98 = v90.Logged == true;
                            end;
                            v97:Push("Removed \"" .. tostring(l_File_1:GetDisplayName() .. "\" from " .. v96.Type .. " Bee"), nil, nil, not v98, false);
                        end;
                        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
v0.Equip = function(v99, v100, v101) --[[ Line: 645 ]] --[[ Name: Equip ]]
    -- upvalues: v0 (copy), v2 (copy), v7 (copy)
    if not v0.Exists(v99, v100, v101) then
        return false;
    else
        local l_File_2 = v99.File;
        if not l_File_2 then
            return false;
        else
            l_File_2 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(l_File_2);
            local v103 = v99.Location or "Case";
            local v104 = nil;
            if v103 == "Bee" then
                local l_BX_0 = v99.BX;
                local l_BY_0 = v99.BY;
                if not l_BX_0 or not l_BY_0 then
                    return false;
                else
                    local v107 = require(game.ReplicatedStorage.Beequips).SearchForCaseEntry(v100, l_File_2);
                    if not v107 then
                        return false;
                    else
                        local v108, v109, v110 = v107:Equip(v100, l_BX_0, l_BY_0);
                        if not v108 then
                            if v109 == "The bee already has a Beequip" then
                                if l_File_2:Equals((require(game.ReplicatedStorage.BeeStats).GetBeequip(v110))) then
                                    v0.Unequip(v99, v100, v101);
                                    return false;
                                else
                                    require(game.ReplicatedStorage.Beequips).UnequipBee(v100, v110);
                                    local v111, v112, v113 = v107:Equip(v100, l_BX_0, l_BY_0);
                                    v108 = v111;
                                    v109 = v112;
                                    v110 = v113;
                                end;
                            elseif v109 == "This Beequip is already equipped" then

                            end;
                        end;
                        l_File_2 = v107:FetchBeequip(v100);
                        v104 = v110;
                        if not v108 then
                            if v101 then
                                require(game.ServerStorage.PlayerTools).Alert(v101, v109, "Red");
                            end;
                            return false, v109;
                        end;
                    end;
                end;
            elseif v103 == "Case" then

            end;
            if v101 then
                if not v99.Mute then
                    local v114 = {
                        File = l_File_2
                    };
                    for v115, v116 in pairs(v99) do
                        v114[v115] = v116;
                    end;
                    v2.ServerCall("ServerItemPackEvent", v101, "Equip", v114);
                end;
            else
                v7();
                if v103 == "Bee" and v104 and not v99.Mute then
                    local v117 = require(game.ReplicatedStorage.AlertBoxes);
                    local v118 = true;
                    if v99.Logged ~= nil then
                        v118 = v99.Logged == true;
                    end;
                    v117:Push("Equipped " .. tostring(l_File_2:GetDisplayName() .. " to " .. v104.Type .. " Bee"), nil, nil, not v118, false);
                end;
                require(game.ReplicatedStorage.Gui.QuestMenu).Update();
            end;
            return true;
        end;
    end;
end;
v0.Icon = function(v119) --[[ Line: 855 ]] --[[ Name: Icon ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v119) then
        return nil;
    else
        return require(game.ReplicatedStorage.Beequips.BeequipTypes).Get(v119.Type).Icon;
    end;
end;
return v0;