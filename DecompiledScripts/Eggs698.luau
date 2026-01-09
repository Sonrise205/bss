local v0 = {};
local v1 = require(game.ReplicatedStorage.EggTypes);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.AlertBoxes);
local v4 = require(game.ReplicatedStorage.NumberCommas);
local v5 = require(game.ReplicatedStorage.Utils.KeyCompressor).New({
    Category = "C", 
    Amount = "A", 
    Type = "T", 
    SilenceSource = "I", 
    VisibleSource = "V", 
    Source = "S", 
    Mute = "M", 
    BufferMsg = "B", 
    Alert = "R", 
    Logged = "L", 
    TreasureID = "D", 
    IgnoreCap = "G", 
    OpenMenu = "o"
});
local function _(v6) --[[ Line: 38 ]] --[[ Name: updateEggTypeGuis ]]
    require(game.ReplicatedStorage.Gui.EggMenu).UpdateEggType(v6);
    require(game.ReplicatedStorage.Gui.PlayerActivesGui).UpdateEggTypeCount(v6);
end;
v0.Exists = function(v8) --[[ Line: 49 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    local l_Amount_0 = v8.Amount;
    if l_Amount_0 == nil or l_Amount_0 < 1 then
        return false;
    else
        local l_Type_0 = v8.Type;
        return v1.Exists(l_Type_0);
    end;
end;
v0.PlayerHas = function(v11, v12) --[[ Line: 57 ]] --[[ Name: PlayerHas ]]
    local l_Amount_1 = v11.Amount;
    if l_Amount_1 == nil then
        return false;
    else
        local l_Type_1 = v11.Type;
        if l_Type_1 == nil then
            return false;
        else
            local v15 = v12.Eggs[l_Type_1];
            if v15 == nil then
                v15 = 0;
            end;
            return l_Amount_1 <= v15;
        end;
    end;
end;
v0.CountAmountPlayerHas = function(v16, v17) --[[ Line: 67 ]] --[[ Name: CountAmountPlayerHas ]]
    if v16.Amount == nil then
        return 0;
    else
        local l_Type_2 = v16.Type;
        if l_Type_2 == nil then
            return 0;
        else
            return v17.Eggs[l_Type_2] or 0;
        end;
    end;
end;
v0.Title = function(v19, v20) --[[ Line: 77 ]] --[[ Name: Title ]]
    -- upvalues: v0 (copy), v1 (copy), v4 (copy)
    if not v0.Exists(v19) then
        return nil;
    else
        local v21 = v1.Get(v19.Type);
        local l_Amount_2 = v19.Amount;
        if v20 or l_Amount_2 == 1 then
            return v21.Title or v21.DisplayName;
        elseif v21.Title then
            return v4(l_Amount_2) .. " " .. v21.Title .. "s";
        else
            return v4(l_Amount_2) .. " " .. v21.PluralDisplayName;
        end;
    end;
end;
v0.CheckRequirements = function(v23, v24) --[[ Line: 102 ]] --[[ Name: CheckRequirements ]]
    -- upvalues: v1 (copy)
    local v25 = v1.Get(v23.Type);
    if not v25 then
        return false;
    elseif not v25.PurchaseRequirements then
        return true;
    elseif not require(game.ReplicatedStorage.StatTools).CheckReqs(v24, v25.PurchaseRequirements) then
        return false;
    else
        return true;
    end;
end;
v0.PurchaseRequirements = function(v26, _) --[[ Line: 129 ]] --[[ Name: PurchaseRequirements ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v26) then
        return nil;
    else
        local v28 = v1.Get(v26.Type);
        if not v28 then
            return nil;
        else
            return v28.PurchaseRequirements;
        end;
    end;
end;
v0.NumericDescription = function(v29) --[[ Line: 143 ]] --[[ Name: NumericDescription ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v29) then
        return nil;
    else
        local v30 = v1.Get(v29.Type);
        local l_Amount_3 = v29.Amount;
        if not l_Amount_3 then
            return nil;
        elseif l_Amount_3 == 1 then
            return "1 " .. v30.DisplayName;
        else
            return l_Amount_3 .. " " .. v30.PluralDisplayName;
        end;
    end;
end;
v0.Description = function(v32) --[[ Line: 160 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v32) then
        return nil;
    else
        local l_v1_Type_0 = v1:GetType(v32.Type);
        local _ = nil;
        if v32.Promo and l_v1_Type_0.PromoDescription then
            return l_v1_Type_0.PromoDescription;
        else
            return l_v1_Type_0.Description;
        end;
    end;
end;
v0.CanGive = function(v35, v36) --[[ Line: 176 ]] --[[ Name: CanGive ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v36 then
        print("cant give pack cause no stats");
        return false;
    elseif not v0.Exists(v35) then
        warn("cant give pack cause either type " .. tostring(v35.Type) .. " doesn't exist or amount " .. tostring(v35.Amount) .. " is invalid, category: ", v35.Category, v35, debug.traceback());
        return false;
    else
        if v35.TreasureID ~= nil then
            local l_Treasures_0 = v36.Treasures;
            if not l_Treasures_0 then
                l_Treasures_0 = {};
                v36.Treasures = l_Treasures_0;
            end;
            for _, v39 in ipairs(l_Treasures_0) do
                if v39 == v35.TreasureID then
                    return false;
                end;
            end;
        end;
        local v40 = v1.Get(v35.Type);
        if v40.Unique then
            local v41 = v36.Eggs[v35.Type];
            if v41 ~= nil and v41 > 0 then
                return false;
            end;
        end;
        if v40.BeeType then
            local v42 = require(game.ReplicatedStorage.BeeTypes):Get(v40.BeeType);
            if v42 and v42.Unique then
                local v43 = require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(v36, nil, nil, v40.BeeType);
                if v43 ~= nil and v43 > 0 then
                    return false;
                end;
            end;
        end;
        return true;
    end;
end;
v0.Icon = function(v44) --[[ Line: 252 ]] --[[ Name: Icon ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v0.Exists(v44) then
        return nil;
    else
        return v1.Get(v44.Type).Icon;
    end;
end;
v0.CanPurchase = function(v45, v46, v47) --[[ Line: 260 ]] --[[ Name: CanPurchase ]]
    -- upvalues: v1 (copy), v0 (copy)
    local l_Type_3 = v45.Type;
    local l_v1_Type_1 = v1:GetType(l_Type_3);
    if not l_v1_Type_1 then
        return false, "Invalid Type";
    elseif not v0.CheckRequirements(v45, v46, v47) then
        return false;
    elseif l_Type_3 == "Basic" then
        return (v45.Amount or 1) < 11000000;
    elseif l_Type_3 == "RoyalJelly" then
        return (v45.Amount or 1) <= 100000000;
    elseif not v45.IgnoreCap and l_v1_Type_1.Capacity then
        local v50 = v45.Amount or 1;
        return (v46.Eggs[v45.Type] or 0) + v50 <= l_v1_Type_1.Capacity, "Capacity Exceeded";
    else
        return true;
    end;
end;
local function v61(v51, v52) --[[ Line: 292 ]] --[[ Name: basicEggCost ]]
    if v52 == nil then
        v52 = 1;
    end;
    if v52 > 1000 then
        return {
            Category = "Honey", 
            Amount = 1e999
        };
    else
        local function _(v53) --[[ Line: 302 ]] --[[ Name: price ]]
            local v54 = 1000;
            local v55 = 0;
            while v55 < v53 - 1 do
                v54 = v54 + v54 * 0.5 + 1000 / (v55 + 1);
                v55 = v55 + 1;
            end;
            if v54 > 10000000 then
                v54 = 10000000;
            end;
            return v54;
        end;
        local v57 = 0;
        for v58 = v51, v51 + v52 - 1 do
            local v59 = 1000;
            local v60 = 0;
            while v60 < v58 - 1 do
                v59 = v59 + v59 * 0.5 + 1000 / (v60 + 1);
                v60 = v60 + 1;
            end;
            if v59 > 10000000 then
                v59 = 10000000;
            end;
            v57 = v57 + v59;
        end;
        v57 = math.floor(v57 + 0.5);
        return {
            Category = "Honey", 
            Amount = v57
        };
    end;
end;
local function _(v62) --[[ Line: 346 ]] --[[ Name: royalJellyCost ]]
    local v63 = 250000 + 10000 * (v62 - 1);
    if v63 > 1000000 then
        v63 = 1000000;
    end;
    return v63;
end;
local function v71(v65, v66) --[[ Line: 362 ]] --[[ Name: multipleRoyalJellyCost ]]
    local v67 = 0;
    local v68 = 0;
    while v68 < v66 do
        local v69 = 250000 + 10000 * (1 + v65 + v68 - 1);
        if v69 > 1000000 then
            v69 = 1000000;
        end;
        local l_v69_0 = v69;
        v67 = v67 + l_v69_0;
        v68 = v68 + 1;
        if l_v69_0 >= 1000000 then
            break;
        end;
    end;
    if v68 < v66 then
        v67 = v67 + (v66 - v68) * 1000000;
    end;
    return v67;
end;
local function _(v72) --[[ Line: 387 ]] --[[ Name: treatCost ]]
    local v73 = 100 + 100 * (v72 - 1);
    if v73 > 10000 then
        v73 = 10000;
    end;
    return v73;
end;
local function v81(v75, v76) --[[ Line: 402 ]] --[[ Name: multipleTreatCost ]]
    if v76 > 10000000000 then
        return 1e999;
    else
        local v77 = 0;
        local v78 = 0;
        while v78 < v76 do
            local v79 = 100 + 100 * (1 + v75 + v78 - 1);
            if v79 > 10000 then
                v79 = 10000;
            end;
            local l_v79_0 = v79;
            v77 = v77 + l_v79_0;
            v78 = v78 + 1;
            if l_v79_0 >= 10000 then
                break;
            end;
        end;
        if v78 < v76 then
            v77 = v77 + (v76 - v78) * 10000;
        end;
        return v77;
    end;
end;
local function _(v82) --[[ Line: 429 ]] --[[ Name: ticketCost ]]
    if v82 > 50000 then
        return math.floor((math.pow(v82 - 50000, 1.85))) * 10000000 + 100000000000;
    else
        local v83 = nil;
        v83 = v82 < 500 and 1.2 or 1.7;
        return math.floor((math.pow(v82 - 1, v83))) * 1000 + 100000;
    end;
end;
local v85 = require(game.ReplicatedStorage.Gui.BeequipMenus);
local l_START_STORAGE_SLOTS_0 = v85.START_STORAGE_SLOTS;
local l_STORAGE_SLOT_UPGRADE_INTERVAL_0 = v85.STORAGE_SLOT_UPGRADE_INTERVAL;
local v88 = math.ceil((v85.MAX_STORAGE_SLOTS - l_START_STORAGE_SLOTS_0) / l_STORAGE_SLOT_UPGRADE_INTERVAL_0);
local function _(v89) --[[ Line: 474 ]] --[[ Name: beequipStorageSlotIntervalCost ]]
    -- upvalues: v88 (copy), l_STORAGE_SLOT_UPGRADE_INTERVAL_0 (copy)
    if v88 < v89 then
        print("exceeded upgrade cost intervals");
        return nil;
    else
        return (math.floor(math.floor((math.pow(v89 * l_STORAGE_SLOT_UPGRADE_INTERVAL_0, 2.2) + 100) / 50) * 50 + 0.5));
    end;
end;
local function _(v91) --[[ Line: 491 ]] --[[ Name: beequipStorageSlotCost ]]
    -- upvalues: l_START_STORAGE_SLOTS_0 (copy), l_STORAGE_SLOT_UPGRADE_INTERVAL_0 (copy), v88 (copy)
    local v92 = math.ceil((v91 - l_START_STORAGE_SLOTS_0) / l_STORAGE_SLOT_UPGRADE_INTERVAL_0);
    local v93;
    if v88 < v92 then
        print("exceeded upgrade cost intervals");
        v93 = nil;
    else
        v93 = math.floor(math.floor((math.pow(v92 * l_STORAGE_SLOT_UPGRADE_INTERVAL_0, 2.2) + 100) / 50) * 50 + 0.5);
    end;
    if not v93 then
        print("nil inervCost");
        return nil;
    else
        return v93 / l_STORAGE_SLOT_UPGRADE_INTERVAL_0;
    end;
end;
v0.GetCost = function(v95, v96) --[[ Line: 635 ]] --[[ Name: GetCost ]]
    -- upvalues: v0 (copy), v1 (copy), v61 (copy), v71 (copy), v81 (copy), l_START_STORAGE_SLOTS_0 (copy), l_STORAGE_SLOT_UPGRADE_INTERVAL_0 (copy), v88 (copy)
    if not v0.Exists(v95) then
        return nil;
    else
        local l_Type_4 = v95.Type;
        local v98 = v96.Totals.Purchases.Eggs[l_Type_4] or 0;
        local v99 = math.floor((v95.Amount or 1) + 0.5);
        if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
            return nil;
        else
            local v100 = v1.Get(l_Type_4);
            if not v100 then
                return nil;
            elseif v100.PurchaseLimit and v98 + v99 > v100.PurchaseLimit then
                return nil;
            elseif v100.Ingredients then
                return (require(game.ReplicatedStorage.DeepCopy)(v100.Ingredients));
            elseif l_Type_4 == "Basic" then
                return (v61(1 + v98, v99));
            elseif l_Type_4 == "RoyalJelly" then
                local v101 = v71(v98, v99);
                return {
                    Category = "Honey", 
                    Amount = v101
                };
            elseif l_Type_4 == "Treat" then
                local v102 = v81(v98, v99);
                return {
                    Category = "Honey", 
                    Amount = v102
                };
            elseif l_Type_4 == "Eviction" then
                return {
                    Category = "Honey", 
                    Amount = 50000 * v99
                };
            elseif l_Type_4 == "Gumdrops" then
                local v103 = math.ceil(math.floor(v95.Amount + 0.5) / 3);
                return {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = v103
                };
            elseif l_Type_4 == "Ticket" then
                local v104 = 0;
                local v105 = 0;
                while v105 < v99 do
                    local v106 = 1 + v98 + v105;
                    local v107;
                    if v106 > 50000 then
                        v107 = math.floor((math.pow(v106 - 50000, 1.85))) * 10000000 + 100000000000;
                    else
                        local v108 = nil;
                        v108 = v106 < 500 and 1.2 or 1.7;
                        v107 = math.floor((math.pow(v106 - 1, v108))) * 1000 + 100000;
                    end;
                    v104 = v104 + v107;
                    v105 = v105 + 1;
                end;
                return {
                    Category = "Honey", 
                    Amount = v104
                };
            elseif l_Type_4 == "BeequipStorageSlot" then
                local v109 = v96.Beequips.StorageSize or l_START_STORAGE_SLOTS_0;
                local v110 = 0;
                for v111 = 1, v99 do
                    local v112 = math.ceil((v109 + v111 - l_START_STORAGE_SLOTS_0) / l_STORAGE_SLOT_UPGRADE_INTERVAL_0);
                    local v113;
                    if v88 < v112 then
                        print("exceeded upgrade cost intervals");
                        v113 = nil;
                    else
                        v113 = math.floor(math.floor((math.pow(v112 * l_STORAGE_SLOT_UPGRADE_INTERVAL_0, 2.2) + 100) / 50) * 50 + 0.5);
                    end;
                    local v114;
                    if not v113 then
                        print("nil inervCost");
                        v114 = nil;
                    else
                        v114 = v113 / l_STORAGE_SLOT_UPGRADE_INTERVAL_0;
                    end;
                    if not v114 then
                        print("exceeded storage slots");
                        return nil;
                    else
                        v110 = v110 + v114;
                    end;
                end;
                v110 = math.floor(v110 + 0.5);
                return {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = v110
                };
            else
                local v115 = v1.Get(l_Type_4);
                local v116 = require(game.ReplicatedStorage.OsTime)();
                if v115.PurchaseDeadline and v115.PurchaseDeadline < v116 then
                    return nil;
                elseif v115.TicketCost then
                    local v117 = v99 * v115.TicketCost;
                    local v118 = {
                        Category = "Eggs", 
                        Type = "Ticket", 
                        Amount = v117
                    };
                    if v115.Sale and v116 < v115.Sale.Expiration then
                        v118.Amount = math.floor(v117 * (1 - v115.Sale.Discount) + 0.5);
                        v118.Discount = v115.Sale.Discount;
                    end;
                    return v118;
                elseif v115.HoneyCost then
                    return {
                        Category = "Honey", 
                        Amount = math.floor(v95.Amount + 0.5) * v115.HoneyCost
                    };
                else
                    return nil;
                end;
            end;
        end;
    end;
end;
v0.PurchaseEffect = function(v119, v120, _) --[[ Line: 779 ]] --[[ Name: PurchaseEffect ]]
    -- upvalues: v0 (copy)
    if not v0.Exists(v119) then
        return false;
    else
        local v122 = v120.Totals.Purchases.Eggs[v119.Type];
        if v122 == nil then
            v122 = 0;
        end;
        v120.Totals.Purchases.Eggs[v119.Type] = v122 + v119.Amount;
        return true;
    end;
end;
v0.Give = function(v123, v124, v125) --[[ Line: 804 ]] --[[ Name: Give ]]
    -- upvalues: v5 (copy), v0 (copy), v1 (copy), v2 (copy), v3 (copy)
    if not v125 then
        v123 = v5:Uncompress(v123);
    end;
    if not v0.Exists(v123) then
        return false;
    elseif not v124 then
        return false;
    else
        local v126 = v124.Eggs[v123.Type];
        if v126 == nil then
            v126 = 0;
        end;
        local v127 = math.floor(v123.Amount + 0.5);
        local v128 = v1.Get(v123.Type);
        local v129 = v126 + v127;
        if v128.Capacity and not v123.IgnoreCap and v128.Capacity < v129 then
            v129 = math.max(v126, v128.Capacity);
        end;
        v124.Eggs[v123.Type] = v129;
        if v128.OnGive then
            v128.OnGive(v124, v127, v125);
        end;
        local v130 = v124.Totals.EggsReceived[v123.Type] or 0;
        v124.Totals.EggsReceived[v123.Type] = v130 + v127;
        if v123.Source then
            local v131 = nil;
            v131 = if type(v123.Source) == "table" then v123.Source else {
                v123.Source
            };
            for _, v133 in ipairs(v131) do
                local l_EggsBySource_0 = v124.Totals.EggsBySource;
                local v135 = l_EggsBySource_0[v123.Type];
                if not v135 then
                    v135 = {};
                    l_EggsBySource_0[v123.Type] = v135;
                end;
                v135[v133] = (v135[v133] or 0) + v127;
            end;
        end;
        if v123.TreasureID then
            table.insert(v124.Treasures, v123.TreasureID);
        end;
        if not v123.Mute then
            if v125 then
                local v136 = v5:Compress(v123);
                v2.ServerCall("ServerItemPackEvent", v125, "Give", v136);
                if v123.Type == "SysHoney" then
                    local v137 = {
                        Category = "Honey", 
                        Amount = v123.Amount, 
                        Source = v123.Source
                    };
                    require(game.ReplicatedStorage.ItemPackages).Give(v137, v124, v125);
                end;
            elseif not v128.Hidden then
                if v123.OpenMenu then
                    require(game.ReplicatedStorage.Gui.EggMenu).Open();
                end;
                local v138 = nil;
                if v123.TreasureID then
                    v138 = if not v123.Amount or v123.Amount == 1 and v128.PluralDisplayName ~= v128.DisplayName then "You found a " .. v0.Title(v123) .. "!" else "You found " .. v0.Title(v123) .. "!";
                    v3:Push(v138, nil, nil, true, false);
                else
                    local v139 = true;
                    if v123.Logged ~= nil then
                        v139 = v123.Logged == true;
                    end;
                    local v140 = v123.VisibleSource or v123.Source;
                    if v140 and type(v140) == "table" then
                        v140 = v140[1];
                    end;
                    if v123.BufferMsg then
                        v3:PushBufferedQuantity(v128.DisplayName, v123.Amount, v140, v139, v128.PluralDisplayName);
                    else
                        local v141 = nil;
                        v141 = if v123.Amount == 1 then "+1 " .. v0.Title(v123) else "+" .. v0.Title(v123);
                        if v140 and not v123.SilenceSource then
                            v141 = v141 .. " (from " .. v140 .. ")";
                        end;
                        v3:Push(v141, nil, nil, not v139, false);
                    end;
                end;
            end;
        end;
        if not v125 then
            local l_Type_5 = v123.Type;
            require(game.ReplicatedStorage.Gui.EggMenu).UpdateEggType(l_Type_5);
            require(game.ReplicatedStorage.Gui.PlayerActivesGui).UpdateEggTypeCount(l_Type_5);
            require(game.ReplicatedStorage.Gui.EggMenu).Resize();
        end;
        return true;
    end;
end;
v0.Take = function(v143, v144, v145) --[[ Line: 1084 ]] --[[ Name: Take ]]
    -- upvalues: v0 (copy), v1 (copy), v2 (copy), v3 (copy)
    if not v0.PlayerHas(v143, v144) then
        return false;
    else
        if not v144.Eggs[v143.Type] then
            v144.Eggs[v143.Type] = 0;
        end;
        local v146 = v144.Eggs[v143.Type] - v143.Amount;
        if v146 < 0 then
            v146 = 0;
        end;
        v144.Eggs[v143.Type] = v146;
        local v147 = v1.Get(v143.Type);
        if v147.OnTake then
            v147.OnTake(v144, v146, v145);
        end;
        if not v143.Mute and v145 then
            v2.ServerCall("ServerItemPackEvent", v145, "Take", v143);
        end;
        if not v145 then
            local v148 = v1.Get(v143.Type);
            if v148 and v143.Alert then
                local v149 = "-" .. require(game.ReplicatedStorage.NumberCommas)(v143.Amount) .. " " .. v148.DisplayName;
                if v143.Amount > 1 then
                    v149 = v149 .. "s";
                end;
                v3:Push(v149, nil, nil, v143.Unlogged, true);
            end;
            local l_Type_6 = v143.Type;
            require(game.ReplicatedStorage.Gui.EggMenu).UpdateEggType(l_Type_6);
            require(game.ReplicatedStorage.Gui.PlayerActivesGui).UpdateEggTypeCount(l_Type_6);
        end;
        return true;
    end;
end;
return v0;