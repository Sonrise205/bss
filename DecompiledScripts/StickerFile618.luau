local v0 = {};
v0.__index = v0;
v0.RANDOM_BIT_SIZE = 27;
v0.CREATOR_ID_BIT_SIZE = 40;
v0.TRADE_COUNT_BIT_SIZE = 19;
v0.CREATION_TIME_BIT_SIZE = 31;
v0.CREATION_ID_BIT_SIZE = 26;
local v1 = {
    {
        {
            Name = "TypeID", 
            Size = 13
        }, 
        {
            Name = "CreatorID", 
            Size = 40
        }
    }, 
    {
        {
            Name = "CreationID", 
            Size = v0.CREATION_ID_BIT_SIZE
        }, 
        {
            Name = "RandomID", 
            Size = 27
        }
    }, 
    {
        {
            Name = "CreationTime", 
            Size = v0.CREATION_TIME_BIT_SIZE
        }, 
        {
            Name = "TradeCount", 
            Size = v0.TRADE_COUNT_BIT_SIZE
        }, 
        {
            Name = "DupeFlag", 
            Size = 1
        }, 
        {
            Name = "ValidatedFlag", 
            Size = 1
        }, 
        {
            Name = "Misc", 
            Size = 1
        }
    }, 
    {
        {
            Name = "BookIndex", 
            Size = 9
        }, 
        {
            Name = "CanvasIndex", 
            Size = 9
        }, 
        {
            Name = "CanvasID", 
            Size = 3
        }, 
        {
            Name = "Loc1", 
            Size = 16
        }, 
        {
            Name = "Loc2", 
            Size = 16
        }
    }
};
v0.new = function() --[[ Line: 99 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v0 (copy)
    local v2 = require(game.ReplicatedStorage.Utils.NumBitsArray).Make(v1, nil, v0);
    local v3 = getmetatable(v2);
    setmetatable(v2, {
        __index = function(v4, v5) --[[ Line: 109 ]] --[[ Name: __index ]]
            -- upvalues: v3 (copy), v2 (copy), v0 (ref)
            local v6 = v3.__index(v2, v5);
            if v6 ~= nil then
                return v6;
            else
                local v7 = v0[v5];
                if v7 then
                    return v7;
                else
                    return (rawget(v4, v5));
                end;
            end;
        end, 
        __newindex = v3.__newindex
    });
    return v2;
end;
v0.FromData = function(v8) --[[ Line: 134 ]] --[[ Name: FromData ]]
    -- upvalues: v1 (copy), v0 (copy)
    local v9 = require(game.ReplicatedStorage.Utils.NumBitsArray).Make(v1, v8, v0);
    local v10 = getmetatable(v9);
    setmetatable(v9, {
        __index = function(v11, v12) --[[ Line: 143 ]] --[[ Name: __index ]]
            -- upvalues: v10 (copy), v9 (copy), v0 (ref)
            local v13 = v10.__index(v9, v12);
            if v13 ~= nil then
                return v13;
            else
                local v14 = v0[v12];
                if v14 then
                    return v14;
                else
                    return (rawget(v11, v12));
                end;
            end;
        end, 
        __newindex = v10.__newindex
    });
    return v9;
end;
v0.FromPart = function(v15) --[[ Line: 169 ]] --[[ Name: FromPart ]]
    -- upvalues: v0 (copy)
    local v16 = v15:WaitForChild("StickerIds", 10);
    if not v16 then
        return nil;
    else
        local v17 = v0.new();
        v17[1] = v16:WaitForChild("Id1").Value;
        v17[2] = v16:WaitForChild("Id2").Value;
        v17[3] = v16:WaitForChild("Id3").Value;
        v17[4] = v16:WaitForChild("Id4").Value;
        return v17;
    end;
end;
v0.FromDynamic = function(v18) --[[ Line: 184 ]] --[[ Name: FromDynamic ]]
    -- upvalues: v0 (copy)
    if v18 == nil then
        return nil;
    elseif type(v18) ~= "table" then
        return nil;
    else
        local v19 = #v18;
        if v19 > 5 then
            return nil;
        else
            local v20 = require(game.ReplicatedStorage.Utils.SanitizeNumber);
            for v21 = 1, v19 do
                local v22 = v20(v18[v21]);
                if not v22 then
                    return nil;
                else
                    v18[v21] = v22;
                end;
            end;
            return v0.FromData(v18);
        end;
    end;
end;
v0.Initialize = function(v23, v24, v25) --[[ Line: 208 ]] --[[ Name: Initialize ]]
    return require(game.ServerStorage.StickerManager).InitializeFile(v23, v24, v25);
end;
v0.InitializeTest = function(v26, v27) --[[ Line: 215 ]] --[[ Name: InitializeTest ]]
    return require(game.ServerStorage.StickerManager).InitializeTestFile(v26, v27);
end;
v0.Clone = function(v28) --[[ Line: 221 ]] --[[ Name: Clone ]]
    -- upvalues: v0 (copy)
    local v29 = {
        v28[1], 
        v28[2], 
        v28[3], 
        v28[4]
    };
    if v28[5] then
        table.insert(v29, v28[5]);
    end;
    return (v0.FromData(v29));
end;
v0.GetInboxAddedTime = function(v30) --[[ Line: 242 ]] --[[ Name: GetInboxAddedTime ]]
    local v31 = v30[5];
    if v31 == nil then
        v31 = v30.CreatedTime;
    end;
    return v31 or 0;
end;
v0.SetInboxAddedTime = function(v32, v33) --[[ Line: 254 ]] --[[ Name: SetInboxAddedTime ]]
    if not v33 then
        v33 = require(game.ReplicatedStorage.OsTime)();
    end;
    v32[5] = v33;
end;
v0.RemoveInboxAddedTime = function(v34) --[[ Line: 266 ]] --[[ Name: RemoveInboxAddedTime ]]
    v34[5] = nil;
end;
v0.PrintTypeName = function(v35) --[[ Line: 275 ]] --[[ Name: PrintTypeName ]]
    local l_TypeID_0 = v35.TypeID;
    print("type " .. l_TypeID_0);
end;
v0.IsSystemSticker = function(v37) --[[ Line: 281 ]] --[[ Name: IsSystemSticker ]]
    local l_v37_TypeDef_0 = v37:GetTypeDef();
    if not l_v37_TypeDef_0 then
        return true;
    else
        return l_v37_TypeDef_0.System or l_v37_TypeDef_0.Test;
    end;
end;
v0.GetX = function(v39) --[[ Line: 293 ]] --[[ Name: GetX ]]
    return v39.Loc1;
end;
v0.SetX = function(v40, v41) --[[ Line: 297 ]] --[[ Name: SetX ]]
    v40.Loc1 = v41;
end;
v0.GetY = function(v42) --[[ Line: 301 ]] --[[ Name: GetY ]]
    return v42.Loc2;
end;
v0.SetY = function(v43, v44) --[[ Line: 305 ]] --[[ Name: SetY ]]
    v43.Loc2 = v44;
end;
v0.GetLocationData = function(v45) --[[ Line: 319 ]] --[[ Name: GetLocationData ]]
    return v45[4];
end;
v0.SetLocationData = function(v46, v47) --[[ Line: 325 ]] --[[ Name: SetLocationData ]]
    v46[4] = v47;
end;
v0.ClearLocationData = function(v48) --[[ Line: 329 ]] --[[ Name: ClearLocationData ]]
    v48:SetLocationData(0);
end;
v0.ClearCanvasPos = function(v49) --[[ Line: 333 ]] --[[ Name: ClearCanvasPos ]]
    v49.CanvasID = 0;
    v49:SetX(0);
    v49:SetY(0);
end;
v0.SetCanvasPos = function(v50, v51, v52, v53) --[[ Line: 339 ]] --[[ Name: SetCanvasPos ]]
    v50.CanvasID = v51;
    v50:SetX(v52);
    v50:SetY(v53);
end;
v0.Peel = v0.ClearCanvasPos;
v0.IsPlaced = function(v54) --[[ Line: 347 ]] --[[ Name: IsPlaced ]]
    return v54.CanvasID > 0;
end;
v0.IsOnHive = function(v55) --[[ Line: 351 ]] --[[ Name: IsOnHive ]]
    local v56 = require(game.ReplicatedStorage.Stickers);
    local l_CanvasID_0 = v55.CanvasID;
    local v58 = false;
    if l_CanvasID_0 > 0 then
        v58 = l_CanvasID_0 < v56.CANVAS_ID_PUBLIC;
    end;
    return v58;
end;
v0.IsInInbox = function(v59) --[[ Line: 358 ]] --[[ Name: IsInInbox ]]
    return v59.BookIndex <= 0;
end;
v0.GetStorageName = function(v60) --[[ Line: 362 ]] --[[ Name: GetStorageName ]]
    if v60:IsInInbox() then
        return "Inbox";
    else
        return "Book";
    end;
end;
v0.GetBookXY = function(v61, v62) --[[ Line: 369 ]] --[[ Name: GetBookXY ]]
    if not v62 then
        v62 = 4;
    end;
    if v61.BookIndex <= 0 then
        return 0, 0;
    else
        local v63 = v61.BookIndex - 1;
        return 1 + v63 % v62, math.floor(v63 / v62) + 1;
    end;
end;
v0.IncrementTradeCount = function(v64) --[[ Line: 382 ]] --[[ Name: IncrementTradeCount ]]
    -- upvalues: v0 (copy)
    local v65 = v64.TradeCount + 1;
    local v66 = 2 ^ v0.TRADE_COUNT_BIT_SIZE - 1;
    if v66 < v65 then
        v65 = v66;
    end;
    v64.TradeCount = v65;
end;
v0.SetNormalizedX = function(v67, v68) --[[ Line: 394 ]] --[[ Name: SetNormalizedX ]]
    v67.Loc1 = math.floor(v68 * 65535 + 0.5);
end;
v0.GetNormalizedX = function(v69) --[[ Line: 400 ]] --[[ Name: GetNormalizedX ]]
    return v69.Loc1 * 1.5259021896696422E-5;
end;
v0.SetNormalizedY = function(v70, v71) --[[ Line: 405 ]] --[[ Name: SetNormalizedY ]]
    v70.Loc2 = math.floor(v71 * 65535 + 0.5);
end;
v0.GetNormalizedY = function(v72) --[[ Line: 411 ]] --[[ Name: GetNormalizedY ]]
    return v72.Loc2 * 1.5259021896696422E-5;
end;
v0.GetTypeDef = function(v73) --[[ Line: 422 ]] --[[ Name: GetTypeDef ]]
    return require(script.Parent.StickerTypes).GetByID(v73.TypeID);
end;
v0.GetTypeName = function(v74) --[[ Line: 428 ]] --[[ Name: GetTypeName ]]
    local l_v74_TypeDef_0 = v74:GetTypeDef();
    if not l_v74_TypeDef_0 then
        return nil;
    else
        return l_v74_TypeDef_0.Name;
    end;
end;
v0.GetImage = function(v76) --[[ Line: 435 ]] --[[ Name: GetImage ]]
    local l_v76_TypeDef_0 = v76:GetTypeDef();
    if not l_v76_TypeDef_0 then
        return nil;
    else
        return l_v76_TypeDef_0.Image;
    end;
end;
v0.GetCosmeticType = function(v78) --[[ Line: 442 ]] --[[ Name: GetCosmeticType ]]
    return v78:GetTypeDef().CosmeticType or "Sticker";
end;
v0.GetCosmeticTypeDef = function(v79) --[[ Line: 448 ]] --[[ Name: GetCosmeticTypeDef ]]
    local v80 = v79:GetTypeDef().CosmeticType or "Sticker";
    return require(game.ReplicatedStorage.CosmeticTypes).Get(v80);
end;
v0.GetDisplayName = function(v81) --[[ Line: 455 ]] --[[ Name: GetDisplayName ]]
    local l_v81_TypeName_0 = v81:GetTypeName();
    if v81:GetCosmeticType() == "Sticker" then
        return l_v81_TypeName_0 .. " Sticker";
    else
        return l_v81_TypeName_0;
    end;
end;
v0.GetSortID = function(v83) --[[ Line: 464 ]] --[[ Name: GetSortID ]]
    local l_v83_TypeDef_0 = v83:GetTypeDef();
    if not l_v83_TypeDef_0 then
        return nil;
    else
        return l_v83_TypeDef_0.SortID;
    end;
end;
v0.IsTradeRestricted = function(v85) --[[ Line: 471 ]] --[[ Name: IsTradeRestricted ]]
    if v85:GetDupeFlag() then
        return true;
    elseif not v85:GetValidatedFlag() then
        return true;
    else
        local l_v85_TypeDef_0 = v85:GetTypeDef();
        if l_v85_TypeDef_0.TradeLimit and v85.TradeCount >= l_v85_TypeDef_0.TradeLimit then
            return true;
        else
            return false;
        end;
    end;
end;
v0.GetDupeFlag = function(v87) --[[ Line: 490 ]] --[[ Name: GetDupeFlag ]]
    return v87.DupeFlag == 1;
end;
v0.SetDupeFlag = function(v88, v89) --[[ Line: 494 ]] --[[ Name: SetDupeFlag ]]
    if v89 then
        v88.DupeFlag = 1;
        return;
    else
        v88.DupeFlag = 0;
        return;
    end;
end;
v0.GetValidatedFlag = function(v90) --[[ Line: 502 ]] --[[ Name: GetValidatedFlag ]]
    return v90.ValidatedFlag == 1;
end;
v0.SetValidatedFlag = function(v91, v92) --[[ Line: 506 ]] --[[ Name: SetValidatedFlag ]]
    if v92 then
        v91.ValidatedFlag = 1;
        return;
    else
        v91.ValidatedFlag = 0;
        return;
    end;
end;
v0.Equals = function(v93, v94) --[[ Line: 516 ]] --[[ Name: Equals ]]
    if v94 == nil then
        return false;
    elseif v93 == v94 then
        return true;
    else
        local v95 = false;
        if v94[2] == v93[2] then
            v95 = false;
            if v94[1] == v93[1] then
                v95 = v93.CreationTime == v94.CreationTime;
            end;
        end;
        return v95;
    end;
end;
v0.ToString = function(v96) --[[ Line: 523 ]] --[[ Name: ToString ]]
    local l_v96_TypeDef_0 = v96:GetTypeDef();
    local l_v96_BookXY_0, v99 = v96:GetBookXY(4);
    return (("{ Type: " .. l_v96_TypeDef_0.Name .. " (" .. tostring(v96.TypeID) .. "), CanvasID: " .. tostring(v96.CanvasID) .. " bx: " .. l_v96_BookXY_0 .. ", by: " .. v99 .. ", bIndex:" .. v96.BookIndex) .. ", CreatorID: " .. tostring(v96.CreatorID) .. ", CreationID: " .. tostring(v96.CreationID) .. ", CreationTime: " .. tostring(v96.CreationTime) .. ", RID: " .. tostring(v96.RandomID)) .. ", TradeCount: " .. tostring(v96.TradeCount) .. ", Flag1: " .. tostring(v96:GetDupeFlag()) .. ", Flag2: " .. tostring(v96:GetValidatedFlag()) .. ", Loc1: " .. tostring(v96.Loc1) .. ", Loc2: " .. tostring(v96.Loc2) .. "}";
end;
v0.GetIDString = function(v100) --[[ Line: 535 ]] --[[ Name: GetIDString ]]
    return tostring(v100[1]) .. "-" .. tostring(v100[2]) .. "-" .. tostring(v100.CreationTime);
end;
v0.DestroyStickerPart = function(v101) --[[ Line: 542 ]] --[[ Name: DestroyStickerPart ]]
    return require(game.ReplicatedStorage.Stickers.StickerPlacer).DestroyStickerPart(v101);
end;
v0.PlaceStickerPart = function(v102, v103, v104, v105, v106) --[[ Line: 547 ]] --[[ Name: PlaceStickerPart ]]
    return require(game.ServerStorage.StickerManager.StickerEditor).PlaceSticker(v103, v102, v104, v105, v106);
end;
v0.GetStickerPart = function(v107) --[[ Line: 553 ]] --[[ Name: GetStickerPart ]]
    local l_v107_IDString_0 = v107:GetIDString();
    return require(game.ReplicatedStorage.Stickers.StickerPlacer).FileToPart[l_v107_IDString_0];
end;
v0.test = function() --[[ Line: 564 ]] --[[ Name: test ]]
    -- upvalues: v0 (copy)
    local v109 = v0.new();
    v109.Loc1 = 3;
    print("loc1: " .. v109.Loc1);
    print("data: " .. v109[3]);
    print(v109);
    v109:PrintTypeName();
end;
return v0;