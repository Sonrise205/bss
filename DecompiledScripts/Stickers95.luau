local v0 = {
    ID_OFFSET_VOUCHER = 5500, 
    ID_OFFSET_HIVE_SKINS = 6000, 
    ID_OFFSET_CUB_SKINS = 7000, 
    CANVAS_ID_PUBLIC = 3, 
    CANVAS_ID_INVALID = 4
};
local v1 = {};
v0.BookUpgradeToCost = function(v2) --[[ Line: 26 ]] --[[ Name: BookUpgradeToCost ]]
    -- upvalues: v1 (copy)
    if v1[v2] then
        return v1[v2];
    else
        local v3 = 20;
        local v4 = 25;
        for _ = 1, v2 - 1 do
            v3 = v3 + v4;
            v4 = v4 + 10;
            v3 = (math.floor(v3 / 10) + 1) * 10;
        end;
        v3 = math.min(1000, v3);
        v1[v2] = v3;
        return v3;
    end;
end;
v0.GetBookUpgradeCostForPlayer = function(v6) --[[ Line: 64 ]] --[[ Name: GetBookUpgradeCostForPlayer ]]
    -- upvalues: v0 (copy)
    local l_BookSize_0 = v0.GetPlayerData(v6).BookSize;
    if v0.MAX_BOOK_SIZE <= l_BookSize_0 then
        return nil;
    else
        local v8 = math.floor((l_BookSize_0 - v0.START_BOOK_SIZE) / v0.BOOK_EXPANSION_SIZE) + 1;
        return v0.BookUpgradeToCost(v8), v8;
    end;
end;
v0.BOOK_SIZE_X = 4;
v0.START_BOOK_SIZE = 16;
v0.BOOK_EXPANSION_SIZE = 8;
v0.MAX_BOOK_SIZE = 400;
v0.MAX_INBOX_SIZE = 200;
v0.INBOX_MAX_DUR = 172800;
v0.NewPlayerData = function() --[[ Line: 98 ]] --[[ Name: NewPlayerData ]]
    -- upvalues: v0 (copy)
    local v9 = {
        BookSize = 16, 
        Book = {}, 
        Inbox = {}
    };
    v0.AssignSpreadID(v9);
    return v9;
end;
v0.AssignSpreadID = function(v10) --[[ Line: 114 ]] --[[ Name: AssignSpreadID ]]
    local v11 = v10.SpreadEpoch or 0;
    local v12 = math.floor(require(game.ReplicatedStorage.CentralTime).GetMonthSinceEpoch() / 6);
    if v11 < v12 then
        v10.SpreadEpoch = v12;
        v10.SpreadID = math.random(2000000000);
    end;
    return v10.SpreadID;
end;
v0.GetPlayerSpreadID = function(v13) --[[ Line: 137 ]] --[[ Name: GetPlayerSpreadID ]]
    -- upvalues: v0 (copy)
    local v14 = v0.GetPlayerData(v13);
    if not v14 then
        return 0;
    else
        return v14.SpreadID or 0;
    end;
end;
v0.GetPlayerStickerTypeSpread = function(v15, v16) --[[ Line: 147 ]] --[[ Name: GetPlayerStickerTypeSpread ]]
    -- upvalues: v0 (copy)
    local v17 = require(game.ReplicatedStorage.Stickers.StickerTypes).Get(v16);
    if not v17 or not v17.PlayerSpread then
        return 1;
    else
        local v18 = v0.GetPlayerSpreadID(v15);
        local l_PlayerSpread_0 = v17.PlayerSpread;
        local v20 = l_PlayerSpread_0[3];
        if v20 then
            v18 = math.floor(v18 / v20);
        end;
        if v18 % l_PlayerSpread_0[1] == l_PlayerSpread_0[2] then
            return 2;
        else
            return 0;
        end;
    end;
end;
v0.NewTotalsData = function() --[[ Line: 185 ]] --[[ Name: NewTotalsData ]]
    return {
        AnyCreated = 0, 
        AnyReceived = 0, 
        AnyTraded = 0, 
        AddedToInbox = 0, 
        HiddenFound = {}, 
        Received = {}, 
        Traded = {}, 
        Discarded = {}, 
        PutOnBoard = {}
    };
end;
v0.GetPlayerData = function(v21) --[[ Line: 209 ]] --[[ Name: GetPlayerData ]]
    -- upvalues: v0 (copy)
    if not v21 then
        warn("trying to get sticker data for nil pstats", debug.traceback());
        return nil;
    else
        local l_Stickers_0 = v21.Stickers;
        if l_Stickers_0 == nil then
            warn("player file did not have Stickers initiated");
            l_Stickers_0 = v0.NewPlayerData();
            v21.Stickers = l_Stickers_0;
        end;
        return l_Stickers_0;
    end;
end;
v0.PlayerStatsToBookMap = function(v23) --[[ Line: 228 ]] --[[ Name: PlayerStatsToBookMap ]]
    -- upvalues: v0 (copy)
    local v24 = v0.GetPlayerData(v23);
    local v25 = require(game.ReplicatedStorage.Stickers.StickerFile);
    local v26 = {};
    for _, v28 in ipairs(v24.Book) do
        v26[v25.FromData(v28).BookIndex] = v28;
    end;
    return v26;
end;
v0.GetStickerAtBookIndex = function(v29, v30) --[[ Line: 242 ]] --[[ Name: GetStickerAtBookIndex ]]
    -- upvalues: v0 (copy)
    local v31 = v0.GetPlayerData(v29);
    local v32 = require(game.ReplicatedStorage.Stickers.StickerFile);
    for _, v34 in ipairs(v31.Book) do
        if v32.FromData(v34).BookIndex == v30 then
            return v34;
        end;
    end;
    return nil;
end;
v0.CountStickersOnHive = function(v35) --[[ Line: 256 ]] --[[ Name: CountStickersOnHive ]]
    -- upvalues: v0 (copy)
    local v36 = 0;
    local v37 = v0.GetPlayerData(v35);
    local v38 = require(game.ReplicatedStorage.Stickers.StickerFile);
    for _, v40 in ipairs(v37.Book) do
        local v41 = v38.FromData(v40);
        if v41:IsPlaced() and v41:GetCosmeticType() == "Sticker" then
            v36 = v36 + 1;
        end;
    end;
    return v36;
end;
v0.PlayerStatsToFirstEmptyBookIndex = function(v42) --[[ Line: 273 ]] --[[ Name: PlayerStatsToFirstEmptyBookIndex ]]
    -- upvalues: v0 (copy)
    local v43 = v0.GetPlayerData(v42);
    if #v43.Book >= v43.BookSize then
        return nil;
    else
        local v44 = v0.PlayerStatsToBookMap(v42);
        for v45 = 1, v43.BookSize do
            if v44[v45] == nil then
                return v45;
            end;
        end;
        return nil;
    end;
end;
v0.AddStickerToPlayerBook = function(v46, v47, v48) --[[ Line: 300 ]] --[[ Name: AddStickerToPlayerBook ]]
    -- upvalues: v0 (copy)
    local v49 = nil;
    if v48 then
        if v0.GetStickerAtBookIndex(v46, v48) then
            return false;
        else
            v49 = v48;
        end;
    else
        v49 = v0.PlayerStatsToFirstEmptyBookIndex(v46);
        if not v49 then
            return false;
        end;
    end;
    table.insert(v0.GetPlayerData(v46).Book, v47);
    v47:RemoveInboxAddedTime();
    v47:ClearLocationData();
    v47.BookIndex = v49;
    return true;
end;
v0.AddStickerToPlayerInbox = function(v50, v51) --[[ Line: 336 ]] --[[ Name: AddStickerToPlayerInbox ]]
    -- upvalues: v0 (copy)
    local v52 = v50.Totals.Stickers.AddedToInbox or 0;
    v50.Totals.Stickers.AddedToInbox = v52 + 1;
    v51:SetInboxAddedTime();
    local l_Inbox_0 = v0.GetPlayerData(v50).Inbox;
    table.insert(l_Inbox_0, 1, v51);
    while #l_Inbox_0 > 200 do
        table.remove(l_Inbox_0, #l_Inbox_0);
    end;
    v51:ClearLocationData();
    return true;
end;
v0.CheckPlayerHasStickerInBook = function(v54, v55) --[[ Line: 367 ]] --[[ Name: CheckPlayerHasStickerInBook ]]
    -- upvalues: v0 (copy)
    local v56 = v0.GetPlayerData(v54);
    for v57, v58 in ipairs(v56.Book) do
        if v55:Equals(v58) then
            return true, v57;
        end;
    end;
    return false;
end;
v0.SearchPlayerStatsForFile = function(v59, v60, _) --[[ Line: 398 ]] --[[ Name: SearchPlayerStatsForFile ]]
    -- upvalues: v0 (copy)
    local v62, v63 = v0.CheckPlayerHasStickerInBook(v59, v60);
    if v62 then
        return true, "Book", v63;
    else
        local l_Inbox_1 = v0.GetPlayerData(v59).Inbox;
        for v65, v66 in ipairs(l_Inbox_1) do
            if v60:Equals(v66) then
                return true, "Inbox", v65;
            end;
        end;
        return false;
    end;
end;
v0.CountStickersOfTypeInBook = function(v67, v68) --[[ Line: 429 ]] --[[ Name: CountStickersOfTypeInBook ]]
    -- upvalues: v0 (copy)
    local v69 = require(script.StickerTypes).NameToID(v68);
    if not v69 then
        return 0;
    else
        local v70 = v0.GetPlayerData(v67);
        local v71 = 0;
        for _, v73 in ipairs(v70.Book) do
            if v73.TypeID == v69 then
                v71 = v71 + 1;
            end;
        end;
        return v71;
    end;
end;
v0.GetTypesInBookMap = function(v74) --[[ Line: 444 ]] --[[ Name: GetTypesInBookMap ]]
    -- upvalues: v0 (copy)
    local v75 = v0.GetPlayerData(v74);
    local v76 = {};
    local v77 = 0;
    local v78 = {};
    for _, v80 in ipairs(v75.Book) do
        local l_v80_TypeName_0 = v80:GetTypeName();
        if not v76[l_v80_TypeName_0] then
            v76[l_v80_TypeName_0] = 0;
            v77 = v77 + 1;
            local l_v80_CosmeticType_0 = v80:GetCosmeticType();
            v78[l_v80_CosmeticType_0] = (v78[l_v80_CosmeticType_0] or 0) + 1;
        end;
        v76[l_v80_TypeName_0] = v76[l_v80_TypeName_0] + 1;
    end;
    return v76, v77, v78;
end;
v0.GetStickersOnHive = function(v83) --[[ Line: 473 ]] --[[ Name: GetStickersOnHive ]]
    -- upvalues: v0 (copy)
    local v84 = v0.GetPlayerData(v83);
    local v85 = {};
    for _, v87 in ipairs(v84.Book) do
        if v87:IsOnHive() then
            table.insert(v85, v87);
        end;
    end;
    return v85;
end;
v0.GetStickersArray = function(v88) --[[ Line: 484 ]] --[[ Name: GetStickersArray ]]
    -- upvalues: v0 (copy)
    local v89 = v0.GetPlayerData(v88);
    local v90 = {
        v89.Book, 
        v89.Inbox
    };
    local v91 = {};
    for _, v93 in ipairs(v90) do
        for _, v95 in ipairs(v93) do
            table.insert(v91, v95);
        end;
    end;
    return v91;
end;
v0.PlayerHasInStack = function(v96, v97) --[[ Line: 508 ]] --[[ Name: PlayerHasInStack ]]
    return require(game.ReplicatedStorage.StickerStack).StickerIsInStack(v96, v97);
end;
v0.RepairInvalidStickersInBook = function(v98) --[[ Line: 518 ]] --[[ Name: RepairInvalidStickersInBook ]]
    -- upvalues: v0 (copy)
    local v99 = v0.GetPlayerData(v98);
    if not v99 then
        return false;
    else
        local l_BookSize_1 = v99.BookSize;
        local v101 = {};
        local v102 = {};
        local function _(v103) --[[ Line: 531 ]] --[[ Name: inspectSF ]]
            -- upvalues: v101 (copy), v102 (copy), l_BookSize_1 (copy)
            local l_BookIndex_0 = v103.BookIndex;
            if v101[l_BookIndex_0] then
                warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", l_BookIndex_0);
                table.insert(v102, v103);
                return;
            elseif l_BookIndex_0 <= 0 or l_BookSize_1 < l_BookIndex_0 then
                warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index");
                table.insert(v102, v103);
                return;
            else
                v101[l_BookIndex_0] = v103;
                return;
            end;
        end;
        for _, v107 in ipairs(v99.Book) do
            local l_BookIndex_1 = v107.BookIndex;
            if v101[l_BookIndex_1] then
                warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", l_BookIndex_1);
                table.insert(v102, v107);
            elseif l_BookIndex_1 <= 0 or l_BookSize_1 < l_BookIndex_1 then
                warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index");
                table.insert(v102, v107);
            else
                v101[l_BookIndex_1] = v107;
            end;
        end;
        if #v102 <= 0 then
            return false;
        else
            while #v102 > 0 do
                local v109 = v102[1];
                local v110 = false;
                for v111 = 1, l_BookSize_1 do
                    if not v101[v111] then
                        v109.BookIndex = v111;
                        v101[v111] = v109;
                        v110 = true;
                        break;
                    end;
                end;
                if v110 then
                    table.remove(v102, 1);
                else
                    break;
                end;
            end;
            print("corrupted SFs: ", #v102);
            for _, v113 in ipairs(v102) do
                warn("Stickers.RepairInvalidStickersInBook: straggler corrupted SF");
                if v0.RemoveStickerFromPlayerStats(v98, v113) then
                    warn("Stickers.RepairInvalidStickersInBook: adding corrupted sticker to inbox");
                    v0.AddStickerToPlayerInbox(v98, v113);
                end;
            end;
            return true;
        end;
    end;
end;
v0.GetFileFromPlayerStats = function(v114, v115) --[[ Line: 604 ]] --[[ Name: GetFileFromPlayerStats ]]
    -- upvalues: v0 (copy)
    local v116 = require(script.StickerFile).FromData(v115);
    if not v116 then
        return nil;
    else
        local v117, v118, v119 = v0.SearchPlayerStatsForFile(v114, v116);
        if not v117 then
            return nil;
        else
            return v0.GetPlayerData(v114)[v118][v119], v118, v119;
        end;
    end;
end;
v0._ResolveTypeID = function(v120) --[[ Line: 622 ]] --[[ Name: _ResolveTypeID ]]
    local v121 = nil;
    local v122 = type(v120);
    if v122 == "number" then
        return v120;
    elseif v122 == "string" then
        return (require(script.StickerTypes).NameToID(v120));
    elseif v122 == "table" then
        return v120.ID;
    else
        error("error: Invalid sticker type", v120, debug.traceback());
        return v121;
    end;
end;
v0.SearchPlayerStatsForType = function(v123, v124, v125, v126) --[[ Line: 641 ]] --[[ Name: SearchPlayerStatsForType ]]
    -- upvalues: v0 (copy)
    local v127 = v0._ResolveTypeID(v124);
    local v128 = v0.GetPlayerData(v123);
    local v129 = nil;
    v129 = if v125 then {
        v128[v125]
    } else {
        v128.Book, 
        v128.Inbox
    };
    for _, v131 in ipairs(v129) do
        for v132, v133 in ipairs(v131) do
            if v133.TypeID == v127 and (not v126 or v133:IsOnHive()) then
                return true, v133, v131, v132;
            end;
        end;
    end;
    return false;
end;
v0.GetTakablesOfType = function(v134, v135, v136) --[[ Line: 671 ]] --[[ Name: GetTakablesOfType ]]
    -- upvalues: v0 (copy)
    local v137 = v0._ResolveTypeID(v135);
    local v138 = v0.GetPlayerData(v134);
    local v139 = 0;
    local v140 = {};
    for _, v142 in ipairs(v138.Book) do
        if v142.TypeID == v137 then
            if v142:IsPlaced() then
                table.insert(v140, v142);
            else
                v139 = v139 + 1;
                table.insert(v140, v139, v142);
                if v136 and v136 <= v139 then
                    break;
                end;
            end;
        end;
    end;
    if not v136 then
        return v140;
    elseif #v140 <= v136 then
        return v140;
    else
        local v143 = table.create(v136);
        table.move(v140, 1, v136, 1, v143);
        return v143;
    end;
end;
v0.GetStickerFromBookByIDs = function(v144, v145) --[[ Line: 723 ]] --[[ Name: GetStickerFromBookByIDs ]]
    -- upvalues: v0 (copy)
    local v146 = v0.GetPlayerData(v144);
    for v147, v148 in ipairs(v146.Book) do
        if v148[1] == v145[1] and v148[2] == v145[2] then
            return v148, v147;
        end;
    end;
    return nil;
end;
v0.ChangeStickerBookIndex = function(v149, v150, v151) --[[ Line: 737 ]] --[[ Name: ChangeStickerBookIndex ]]
    -- upvalues: v0 (copy)
    local v152 = v0.GetPlayerData(v149);
    if v151 <= 0 or v152.BookSize < v151 then
        warn("Trying to change Sticker's book index to invalid index ", v151);
        return false, "Invalid book index";
    else
        local v153, v154 = v0.CheckPlayerHasStickerInBook(v149, v150);
        if not v153 then
            return false, "Not in book";
        elseif v154 == v151 then
            return false, "Already there";
        else
            local v155 = nil;
            for _, v157 in ipairs(v152.Book) do
                if v157.BookIndex == v151 then
                    v155 = v157;
                    break;
                end;
            end;
            if v155 then
                v155.BookIndex = v154;
            end;
            v150.BookIndex = v151;
            return true;
        end;
    end;
end;
v0.GiveStickerToPlayerStats = function(v158, v159, v160, v161) --[[ Line: 779 ]] --[[ Name: GiveStickerToPlayerStats ]]
    -- upvalues: v0 (copy)
    v159 = require(script.StickerFile).FromData(v159);
    local v162, v163, v164 = v0.SearchPlayerStatsForFile(v158, v159);
    if v162 then
        return false, v163, v164;
    else
        local v165 = false;
        if not v161 then
            v165 = v0.AddStickerToPlayerBook(v158, v159);
        end;
        local v166 = nil;
        if v165 then
            v166 = "Book";
        else
            v165 = v0.AddStickerToPlayerInbox(v158, v159);
            if v165 then
                v166 = "Inbox";
            end;
        end;
        if not v165 then
            return false;
        else
            local v167 = tostring(v159.TypeID);
            local v168 = v158.Totals.Stickers.AnyReceived or 0;
            v158.Totals.Stickers.AnyReceived = v168 + 1;
            local v169 = v158.Totals.Stickers.Received[v167] or 0;
            v158.Totals.Stickers.Received[v167] = v169 + 1;
            if v160 then
                local l_ReceivedBySource_0 = v158.Totals.Stickers.ReceivedBySource;
                if not l_ReceivedBySource_0 then
                    l_ReceivedBySource_0 = {};
                    v158.Totals.Stickers.ReceivedBySource = l_ReceivedBySource_0;
                end;
                if type(v160) == "string" then
                    l_ReceivedBySource_0[v160] = (l_ReceivedBySource_0[v160] or 0) + 1;
                else
                    for _, v172 in ipairs(v160) do
                        l_ReceivedBySource_0[v172] = (l_ReceivedBySource_0[v172] or 0) + 1;
                    end;
                end;
            end;
            return true, v166;
        end;
    end;
end;
v0.RemoveStickerFromPlayerStats = function(v173, v174) --[[ Line: 857 ]] --[[ Name: RemoveStickerFromPlayerStats ]]
    -- upvalues: v0 (copy)
    local v175, v176, v177 = v0.SearchPlayerStatsForFile(v173, v174);
    if not v175 then
        return false;
    else
        local v178 = v0.GetPlayerData(v173)[v176];
        table.remove(v178, v177);
        v174:ClearLocationData();
        return true, v176, v177;
    end;
end;
v0.InitializePlayerStatClasses = function(v179) --[[ Line: 876 ]] --[[ Name: InitializePlayerStatClasses ]]
    -- upvalues: v0 (copy)
    local v180 = require(script.StickerFile);
    local v181 = v0.GetPlayerData(v179);
    if not v181 then
        warn("Cannot initialize player sticker classes, nil data", debug.traceback());
        return;
    else
        for _, v183 in ipairs(v181.Book) do
            v180.FromData(v183);
        end;
        for _, v185 in ipairs(v181.Inbox) do
            v180.FromData(v185);
        end;
        return;
    end;
end;
v0.MoveStickerFromInboxToBook = function(v186, v187, v188) --[[ Line: 899 ]] --[[ Name: MoveStickerFromInboxToBook ]]
    -- upvalues: v0 (copy)
    local v189 = v0.GetPlayerData(v186);
    local v190 = 0;
    local l_Inbox_2 = v189.Inbox;
    for v192, v193 in ipairs(l_Inbox_2) do
        if v187:Equals(v193) then
            v190 = v192;
            break;
        end;
    end;
    if v190 == 0 then
        return false;
    elseif v0.GetStickerAtBookIndex(v186, v188) then
        return false;
    else
        v187 = v189.Inbox[v190];
        table.remove(l_Inbox_2, v190);
        v0.AddStickerToPlayerBook(v186, v187, v188);
        return true;
    end;
end;
v0.UpdateStickerOnClient = function(v194) --[[ Line: 938 ]] --[[ Name: UpdateStickerOnClient ]]
    -- upvalues: v0 (copy)
    local v195 = require(script.StickerFile);
    local _ = v195.FromData(v194);
    local v197 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v197 then
        return;
    else
        local v198, v199, v200 = v0.GetFileFromPlayerStats(v197, v194);
        if not v198 then
            return;
        else
            local v201 = v0.GetPlayerData(v197);
            local v202 = v195.FromData(v194);
            local l_BookIndex_2 = v198.BookIndex;
            local l_BookIndex_3 = v202.BookIndex;
            if l_BookIndex_2 ~= l_BookIndex_3 then
                if v199 == "Inbox" then
                    table.remove(v201.Inbox, v200);
                    v0.AddStickerToPlayerBook(v197, v198, l_BookIndex_3);
                else
                    v0.ChangeStickerBookIndex(v197, v198, l_BookIndex_3);
                end;
            end;
            v198:SetLocationData(v202:GetLocationData());
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(v198);
            return;
        end;
    end;
end;
v0.InitClientListeners = function() --[[ Line: 1001 ]] --[[ Name: InitClientListeners ]]
    -- upvalues: v0 (copy)
    local v205 = require(game.ReplicatedStorage.Events);
    v205.ClientListen("StickerPlacement", function(v206) --[[ Line: 1006 ]]
        -- upvalues: v0 (ref)
        v0.UpdateStickerOnClient(v206);
    end);
    v205.ClientListen("StickerPeel", function(v207) --[[ Line: 1019 ]]
        -- upvalues: v0 (ref)
        v0.UpdateStickerOnClient(v207);
    end);
    local l_PublicStickers_0 = workspace:FindFirstChild("PublicStickers");
    local function v212(v209) --[[ Line: 1029 ]] --[[ Name: addPublicStickerClickDetector ]]
        -- upvalues: v205 (copy)
        local v210 = require(script.StickerFile).FromPart(v209);
        if not v210 then
            warn("invalid part added to public sticker folder");
            return;
        else
            local l_ClickDetector_0 = Instance.new("ClickDetector");
            l_ClickDetector_0.Parent = v209;
            l_ClickDetector_0.MaxActivationDistance = 50;
            l_ClickDetector_0.MouseClick:Connect(function() --[[ Line: 1042 ]]
                -- upvalues: v210 (copy), v205 (ref)
                print("calling StickerPublicClick for ", v210:ToString());
                v205.ClientCall("StickerPublicClick", v210);
            end);
            return;
        end;
    end;
    for _, v214 in ipairs(l_PublicStickers_0:GetChildren()) do
        v212(v214);
    end;
    l_PublicStickers_0.ChildAdded:Connect(function(v215) --[[ Line: 1054 ]]
        -- upvalues: v212 (copy)
        print("child added to public stickers");
        if not v215:IsA("BasePart") then
            return;
        else
            v212(v215);
            return;
        end;
    end);
end;
v0.SortBook = function(v216) --[[ Line: 1068 ]] --[[ Name: SortBook ]]
    -- upvalues: v0 (copy)
    local l_Book_0 = v0.GetPlayerData(v216).Book;
    table.sort(l_Book_0, function(v218, v219) --[[ Line: 1075 ]]
        local l_v218_SortID_0 = v218:GetSortID();
        local l_v219_SortID_0 = v219:GetSortID();
        if l_v219_SortID_0 < l_v218_SortID_0 then
            return false;
        elseif l_v218_SortID_0 < l_v219_SortID_0 then
            return true;
        else
            local v222 = v218:IsPlaced();
            if v222 == v219:IsPlaced() then
                if v218.CreationTime == v219.CreationTime then
                    if v218.CreatorID ~= v219.CreatorID then
                        return v218.CreatorID < v219.CreatorID;
                    else
                        return v218.CreationID < v219.CreationID;
                    end;
                else
                    return v218.CreationTime < v219.CreationTime;
                end;
            else
                return v222;
            end;
        end;
    end);
    local v223 = false;
    for v224, v225 in pairs(l_Book_0) do
        if v225.BookIndex ~= v224 then
            v223 = true;
            v225.BookIndex = v224;
        end;
    end;
    return v223;
end;
return v0;